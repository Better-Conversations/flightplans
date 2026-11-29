# Copyright (c) 2026 Better Conversations Foundation Ltd.
# Licensed under CC-BY-SA-4.0. See LICENSE-CONTENT.txt.

require 'bcf/flightplans'
require_relative './common_blocks'
require_relative './common_resources'

MODULE_6 = BCF::FlightPlans::ConventionalFlightPlan.build do
  module_title "Applications"
  module_number 6

  learning_outcomes <<~MD
    Learners will be able to:
      -	Describe the personal impact of the Better Conversations course
      -	Identify what they would like to take forward or pass on

      Suggested learning outcomes for further trainings/interventions
      -	Follow up with individual meetings on next steps
  MD

  block(BCF::FlightPlans::CommonBlocks::PRE_FLIGHT)

  block(BCF::FlightPlans::CommonBlocks::GREETING)

  instruction_starts

  block(name: "Welcome", lead_by: :fx1) do
    length 4
    resources do
      flipchart(
        :flip_1,
        comment: "",
        description: "Course outline and agenda (pre-prepared)",
        scribed_by: :fx1
      )
    end

    facilitator do
      instruction <<~MD
        Welcome people and introduce facilitator(s), producer and any observers and briefly explain their roles.

        Point out where this module is on the course overview on the flip.
      MD

      spoken "We are on Module 6, where we consider the personal impact of the course and what you would like to take forward or pass on."
      spoken "We’ve covered State, Assumptions, Context, Listening with Curiosity, and Intentional Conversations over the past few weeks."

      instruction "Go through agenda on flip"
    end

  end

  block(BCF::FlightPlans::CommonBlocks::ANY_QUESTIONS)

  block(BCF::FlightPlans::CommonBlocks::STATE_CHECKIN_TLM)

  block(name: "Fieldwork recap", lead_by: :fx2) do
    length 4
    section_comment "Gather comments in chat and pick out some examples"

    facilitator do
      spoken "Let’s do a quick recap of the fieldwork."
      spoken "We explored Intentional Conversations last time."

      spoken_exact <<~MD
        Thinking about a conversation you’ve had that mattered to you:
        - What did you intend for that conversation?
        - What was the impact on you and the other person?
      MD

      spoken "Please share only what you’d like to and put your answers in the chat, so we hear from everyone quickly."

      handover "for BOR on personal impact"
    end

    producer do
      chat <<~CHAT
        Thinking about a conversation you’ve had that mattered to you:

        - What did you intend for that conversation?
        - What was the impact on you and the other person?
      CHAT

      instruction "Prepare BORs in 2/3s for 6 minutes if not already done."
    end

  end

  block(name: "Breakout 1", lead_by: :fx1) do
    length 8
    section_comment "(2 min briefing)"

    resources do
      breakout_room(:bor_1, default_duration: 6, halfway_message: true)
    end

    facilitator do
      spoken "We’re going to send you into breakout rooms for 6 minutes to explore the impact the course has had on you personally."
      spoken "There are some questions going into the chat that will help you discuss that impact."
      spoken "It should travel to the breakout room with you. If you are on a mobile device, you might want to take a note of it in case you can’t see it."
      spoken_exact <<~MD
        Thinking of your experience of the Better Conversations course, and the conversations you have been having recently:

        - What surprised you about this course?
        - What do you do differently now?
        - Knowing this, what difference does this make to you?
      MD

      spoken_exact "Manage the time so everyone has a chance to contribute. Please only share what you are comfortable sharing."
      spoken "We will send a message into the rooms to let you know when you are halfway through the time."
      spoken "When you come back, we will talk about your experience of the course and what you might be doing differently."
      spoken "Any questions before we send you in?"
    end

    producer do
      instruction "Copy to chat when you hear the facilitator say this: "

      chat <<~CHAT
        Thinking of your experience of the Better Conversations course, and the conversations you have been having recently:

        - What surprised you about this course?

        - What do you do differently now?

        - Knowing this, what difference does this make to you?

        Manage the time so everyone has a chance to contribute. Please only share what you are comfortable sharing.
      CHAT

      instruction "When the facilitator has finished talking tell the group you are going to send them into BORs for 6 minutes"
      send_into_bor :bor_1
    end
  end

  block(name: "Unpack Breakout 1", lead_by: :fx1) do
    length 8

    resources do
      flipchart(
        :flip_2,
        comment: "Summarise responses on flip, using people's words",
        description: "Personal impact of course",
        scribed_by: :fx2
      )
    end

    facilitator do
      spoken "Let’s find out what you discovered:"
      spoken_exact "What surprised you about the course?"
      spoken_exact "What do you do differently now?"
      spoken_exact "Knowing that, what difference does that make, to you?"

      instruction "Facilitate brief discussion."

      handover "for the section on Better Conversations"
    end

    producer do
      instruction "Copy to chat when you hear the facilitator say this:"
      chat <<~CHAT
        - What surprised you about the course?
        - What do you do differently now?
        - Knowing that, what difference does that make, to you?
      CHAT

      instruction "Prepare BORs in 2/3s for 8 minutes"
    end
  end

  block(name: "About Better Conversations", lead_by: :sponsor) do
    length 8

    facilitator do
      instruction "Customise this section and the rest of the module for your own audience. What you cover here shapes the questions in Breakout 2 and the close. The rest of the module follows our example format and script."
      instruction "You could introduce your other offerings, or link back to project goals, organisational strategy etc."
      instruction "The spoken lines below are example text written from the Foundation's perspective. Replace them with your own."

      spoken "Thank you for giving up your time over the last few weeks."

      spoken "We'll share a little about where this course comes from."
      spoken "We believe in the power of conversation to change the world for the better. The non-profit Better Conversations Foundation was formed to support this course."
      spoken "We also know that learning these skills needs to be more accessible. We were inspired by the open source movement and the way it has revolutionised the software industry, so the course materials are freely available."
      spoken "You can use the course materials freely, under a Creative Commons licence. You can also modify them to suit your audience. And take as much or as little from them as you need."
      spoken "You are free to deliver the course in your own organisation or on a commercial basis."
      spoken "You can find the course materials and more information on the Better Conversations website. There’s a link going into the chat."

      spoken "Any questions on this before we move on?"

      handover "for BOR on what to pass on"
    end

    producer do
      instruction "Copy to chat when the facilitator mentions the website:"
      chat "https://betterconversations.foundation"
    end

  end

  block(name: "Breakout 2", lead_by: :fx2) do
    length 9
    section_comment "(1 min briefing)"

    resources do
      breakout_room(:bor_2, default_duration: 8, halfway_message: true)
    end

    facilitator do
      instruction "Example questions: adapt these to your customisation."
      spoken "We are going to put you into breakouts again. You will have 8 minutes to discuss these suggested questions."

      spoken_exact <<~MD
        Thinking about your experience of the course, and the conversations you've been having:

        - What was the most valuable aspect of this course for you?
        - What is one thing you'd change about the course?
        - Is there anything from this course you'd like to pass on to others?
      MD

      spoken_exact "Manage the time so everyone has a chance to reflect on the questions. Please only share what you are comfortable sharing."
      spoken "When you return, we will discuss what you found out."
      spoken "Any questions before we send you in?"

    end

    producer do
      chat <<~CHAT
        Thinking about your experience of the course, and the conversations you've been having:

        - What was the most valuable aspect of this course for you?
        - What is one thing you'd change about the course?
        - Is there anything from this course you'd like to pass on to others?

        Manage the time so everyone has a chance to reflect on the questions. Please only share what you are comfortable sharing.
      CHAT

      instruction <<~MD
        When the facilitator has finished giving the instructions/answering questions, tell the group you are going to send them into BORs for 8 minutes
      MD

      send_into_bor :bor_2
    end

  end

  block(name: "Unpack Breakout 2", lead_by: :fx2) do
    length 10

    resources do
      flipchart(
        :flip_3,
        comment: "Summarise responses on flip, using people's words",
        description: "Most valuable aspects and suggested changes",
        scribed_by: :fx1
      )
    end
    facilitator do
      spoken "Let’s find out what you discussed."
      spoken_exact "What was the most valuable aspect of this course for you?"
      spoken_exact "What is one thing you'd change about the course?"

      instruction "Facilitate brief discussion suggesting people can also put their answers in the chat. Aim for 2-3 examples of each, with one from the chat."

      spoken "And is there anything from the course you'd like to pass on to others?"

      handover "to close the session"
    end

    producer do
      chat <<~CHAT
        - What was the most valuable aspect of this course for you?
        - What is one thing you'd change about the course?
        - Is there anything from this course you'd like to pass on to others?
      CHAT
    end

  end

  block(name: "Close", lead_by: :fx1) do
    length 4

    facilitator do
      spoken "We are near the end of this module and our course. We’d like to thank you all for taking part in these conversations."
      spoken "We hope you’ll take something from the course and share it with your family, friends, teams or organisations."
      spoken "Are there any questions before we close the session?"
      spoken "There’s no fieldwork for this module."
      spoken "If you have any further questions or anything you’d like to share today, we will stay on the Zoom call for a few minutes after the session has finished."

      handover
    end

    producer do
      instruction "If leaving the session early, make facilitator a host first"
    end
  end

  instruction_ends

  block(BCF::FlightPlans::CommonBlocks::SPONSOR_CLOSE)
  block(BCF::FlightPlans::CommonBlocks::SPONSOR_DEBRIEF)

end
