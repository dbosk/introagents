#!/bin/bash
# The lecture in one command; `make present` runs this.
#
# 1. Start the support bot in the background.  Its launcher writes the
#    phones' address to bot-url.tex, which the slides show as a QR code.
# 2. Run `mentipy present`.  It starts the poll server and only then
#    builds the slides, so that they carry both servers' addresses, and
#    opens them.  This terminal then shows the answers to the open poll:
#    keep it off the projector.
# 3. Control-C stops the polls and then the bot, which reports what it
#    spent.  The slides stay open.
#
# A bot that is already running (chatbot/run.sh in another terminal) is
# used as it is and left running.
#
# Usage: present.sh [OPTIONS FOR MENTIPY PRESENT]
# Environment:
#   BOTFLAGS        options for the bot, such as "--students 80"
#   MENTIPY_PORT    the poll server's port (default 8082)
#   SLIDES_COMMAND  what builds and opens the slides
#   OPEN_DASHBOARD  what opens the bot's dashboard; empty: nothing does
set -euo pipefail
cd "$(dirname "$0")"

# Without -interaction=nonstopmode a LaTeX error would wait for an
# answer that nobody can give: the build's output goes to a log.
default_slides="make slides.pdf"
default_slides+=" LATEXFLAGS='-shell-escape -interaction=nonstopmode'"
default_slides+=" && pdfpc -w both slides.pdf"
: "${SLIDES_COMMAND:=$default_slides}"
: "${OPEN_DASHBOARD=xdg-open}"
# Mentipy's own default port is 8080, which is the bot's; the bot
# keeps it, and its dashboard has 8081.
: "${MENTIPY_PORT:=8082}"
log=bot.log

bot_address() {
    sed -n 's/.*{\(http[^}]*\)}.*/\1/p' bot-url.tex 2>/dev/null
}

bot_answers() {
    local address
    address=$(bot_address)
    [ -n "$address" ] && curl -s -o /dev/null --max-time 2 "$address"
}

# Control-C in the bot's own terminal lets it print what it spent, so
# the same signal is sent here, to the bot's whole process group.  A
# bot that ignores it (one started where interrupts are ignored, as
# under nohup) is terminated instead.
stop_bot() {
    if [ -n "${bot:-}" ] && kill -0 "$bot" 2>/dev/null; then
        kill -INT -- "-$bot" 2>/dev/null || true
        for _ in $(seq 15); do
            kill -0 "$bot" 2>/dev/null || break
            sleep 0.2
        done
        kill -TERM -- "-$bot" 2>/dev/null || true
        wait "$bot" 2>/dev/null || true
        echo "The bot has stopped.  Its last words ($log):"
        tail -n 1 "$log"
    fi
}
trap stop_bot EXIT

# A LaTeX error deletes the PDF, also a good one from an earlier build.
if [ -e slides.pdf ]; then
    cp -L slides.pdf slides-before-present.pdf
fi

if bot_answers; then
    echo "Using the bot that is already running at $(bot_address)"
    echo "(its dashboard's address is in the terminal that started it)."
else
    # With job control on, the bot gets a process group of its own:
    # Control-C in this terminal reaches the polls and not the bot, and
    # the bot does not start with interrupts ignored, as a background
    # job otherwise does.
    set -m
    # shellcheck disable=SC2086  # BOTFLAGS holds several options
    ./chatbot/run.sh chatbot.py ${BOTFLAGS:-} >"$log" 2>&1 &
    bot=$!
    set +m
    for _ in $(seq 150); do
        grep -q '^Dashboard:' "$log" && break
        if ! kill -0 "$bot" 2>/dev/null; then
            echo "The bot did not start:" >&2
            cat "$log" >&2
            exit 1
        fi
        sleep 0.2
    done
    if ! bot_answers; then
        echo "The bot does not answer at '$(bot_address)':" >&2
        cat "$log" >&2
        exit 1
    fi
    cat "$log"
    dashboard=$(sed -n 's/^Dashboard: *\(http[^ ]*\).*/\1/p' "$log")
    if [ -n "$OPEN_DASHBOARD" ]; then
        $OPEN_DASHBOARD "$dashboard" >/dev/null 2>&1 &
    fi
fi

mentipy present --port "$MENTIPY_PORT" \
    --slides-command "$SLIDES_COMMAND" "$@"
