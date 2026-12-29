#!/bin/bash
# Writes install-prompt-authority.txt, the Non-Agent Authority OS paste, from install-prompt.txt.
#
# install-prompt.txt (the Agent Authority OS) is the one paste anybody edits; every word of it was
# tested (README). The Non-Agent paste is that text with three things changed, and nothing else:
#   - the product's name,
#   - which kmc it downloads (/kmc/coach, the coaches' kit, on Krista's server),
#   - the folder (BOSS-Authority-OS, so it never lands in an agent BOSS-OS folder on the same computer).
# CI fails when the file here is not exactly what this script writes, so edit install-prompt.txt
# and run this, never the generated file.
set -eu
cd "$(dirname "$0")"
sed -e 's/^Install my Agent Authority Operating System\./Install my Authority Operating System./' \
    -e 's#https://kmc-os-server\.vercel\.app/kmc into it#https://kmc-os-server.vercel.app/kmc/coach into it#' \
    -e 's/BOSS-OS/BOSS-Authority-OS/g' \
    install-prompt.txt > install-prompt-authority.txt
# Each change must have happened, or install-prompt.txt was reworded under this script.
grep -q '^Install my Authority Operating System\.' install-prompt-authority.txt
grep -q 'https://kmc-os-server\.vercel\.app/kmc/coach into it' install-prompt-authority.txt
grep -q 'BOSS-Authority-OS' install-prompt-authority.txt
! grep -q 'Agent Authority' install-prompt-authority.txt

# The live event's paste (Jerry, 2026-12-15): BOSS for the day at Krista's two-day events. The same
# paste with five things changed, and nothing else:
#   - the product: BOSS for today, from the event code, not a purchase,
#   - which kmc it downloads (/kmc/event, the event kit on Krista's server),
#   - the folder (BOSS-Event, so it never lands in a BOSS-OS folder on the same computer),
#   - the email it asks for: the one typed on the event page with the day's code,
#   - the first message of the new session: set up my BOSS (the event kit has no "set up my OS").
sed -e "s/^Install my Agent Authority Operating System\. It is Krista Mashore Coaching's BOSS system, which I bought\./Install BOSS for Krista Mashore's live event. It is Krista Mashore Coaching's BOSS system, which I have for today./" \
    -e 's#https://kmc-os-server\.vercel\.app/kmc into it#https://kmc-os-server.vercel.app/kmc/event into it#' \
    -e 's/BOSS-OS/BOSS-Event/g' \
    -e 's/ask me for the email address I bought with, or the one my free trial is under,/ask me for the email address I typed on the event page with today'"'"'s code,/' \
    -e 's/starting with the message set up my OS,/starting with the message set up my BOSS,/' \
    -e 's/where I type set up my OS\./where I type set up my BOSS./' \
    install-prompt.txt > install-prompt-event.txt
grep -q "^Install BOSS for Krista Mashore's live event\." install-prompt-event.txt
grep -q 'https://kmc-os-server\.vercel\.app/kmc/event into it' install-prompt-event.txt
grep -q 'BOSS-Event' install-prompt-event.txt
grep -q "typed on the event page with today's code" install-prompt-event.txt
! grep -q 'set up my OS' install-prompt-event.txt
! grep -q 'bought\|free trial\|Agent Authority' install-prompt-event.txt

# Dental BOSS (Jerry, 2026-12-22): the dentist-office BOSS, built with Home Team Prescott and granted
# by GoHighLevel's Affiliate Contracts field. The same paste with five things changed, and nothing else:
#   - the product's name, Dental BOSS,
#   - which kmc it downloads (/kmc/dental, the dental kit on Krista's server),
#   - the folder (BOSS-Dental-OS, so it never lands in another BOSS folder on the same computer),
#   - the email it asks for: there is no Dental BOSS free trial,
#   - whose server it runs from is named, since the product's name no longer says.
sed -e "s/^Install my Agent Authority Operating System\. It is Krista Mashore Coaching's BOSS system, which I bought\./Install my Dental BOSS. It is the BOSS system for dental offices, which I bought./" \
    -e 's#https://kmc-os-server\.vercel\.app/kmc into it#https://kmc-os-server.vercel.app/kmc/dental into it#' \
    -e 's/BOSS-OS/BOSS-Dental-OS/g' \
    -e 's/ask me for the email address I bought with, or the one my free trial is under,/ask me for the email address I bought with,/' \
    -e "s/ It runs from her server: / It runs from Krista Mashore's server: /" \
    install-prompt.txt > install-prompt-dental.txt
grep -q '^Install my Dental BOSS\.' install-prompt-dental.txt
grep -q 'https://kmc-os-server\.vercel\.app/kmc/dental into it' install-prompt-dental.txt
grep -q 'BOSS-Dental-OS' install-prompt-dental.txt
grep -q "It runs from Krista Mashore's server: " install-prompt-dental.txt
! grep -q 'free trial\|Agent Authority' install-prompt-dental.txt
