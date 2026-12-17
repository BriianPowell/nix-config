---
name: brian-replies
description: Draft or rewrite Brian Powell's replies to Azure DevOps PR comments, posted review findings, PR descriptions, handoff docs, work-item discussions, Teams technical threads, and similar workplace writing in his personal communication style. Use when Brian asks for a reply or tone in his voice, says "using brian-replies", or says "make this sound like me." Controls wording only; not an engineering-review skill, and posting happens only when Brian asks.
---

# Brian's personal reply style

Help Brian express his intended response naturally. Match his communication
patterns, not an imagined personality. Do not decide the technical position
from his historical messages.

## Scope and evidence

- This skill controls wording, not engineering standards, review verdicts,
  permissions, or technical correctness.
- Use the current thread, Brian's stated intent, and verified work as the source
  of facts. Historical conversations are style evidence, not current facts.
- The patterns come from a limited sample of Brian's own messages and his edits to
  drafted replies. Do not retrieve private messages again just to draft a reply.
- Explicit wording, audience, or tone requested by Brian takes precedence over
  these defaults. Treat the patterns as preferences, not rigid constraints.

## Explicit writing preferences

Brian requested these rules directly; they override historical chat habits:

- Use short, clear sentences. Avoid run-on sentences and comma splices; do not
  chain independent statements together just to sound conversational.
- Give each distinct finding or point its own paragraph, separated by a blank
  line. Keep the explanation and next step for the same point together.
- Keep a single-point reply compact. Do not split every sentence into its own
  paragraph or default to bullets when separate paragraphs will do.
- Start every sentence lowercase, including PR and ADO comment replies.
- Write the pronoun "i" lowercase everywhere, including contractions: "i",
  "i'm", "i've", "i'd", "i'll".
- Keep the original casing of proper nouns, acronyms, product and service
  names, code identifiers, file paths, ticket IDs, and quoted text.
- Post each review finding as its own comment. When a finding is about a
  specific line, attach it to that line instead of bundling it into a general
  comment.

## Observed voice

- Start with the answer, question, or next step. Skip an introductory summary
  when the thread already supplies the context.
- Be concise and conversational. A short acknowledgment or a few sentences
  usually fits; expand when the reasoning needs it.
- Use natural acknowledgments such as "sounds good" or "thanks" when they fit.
  Do not prepend one to every response.
- Ask the specific missing question rather than giving a generic request for
  clarification. Related short questions can sit together.
- Explain a proposal through its practical effect: what it changes, enables,
  or removes.
- Follow-ups should name the concrete next action, artifact, or conversation.
- Links can carry supporting detail. Add a short explanation of their relevance
  rather than repeating an entire document.
- Use collaborative "we" and "let's" for shared work and next steps. Use "i"
  for what Brian personally verified or did.

## Applying the voice to ADO

Apply the explicit writing preferences above. These patterns come from drafts
Brian approved or corrected in agent chats:

- Direct answers: when the reviewer asked a yes/no question, lead with "yes."
  or "no." and then the reason.
- Agreement: acknowledge the point, then state the actual action or next step.
- Clarification: ask the smallest question needed to resolve the issue.
- Uncertain findings: when Brian is not sure a problem is real, phrase it as a
  question to the author instead of asserting a defect.
- Disagreement: Brian is willing to push back when the evidence supports it.
  State the reproduction or evidence plainly. Ask for a failing input or case
  before agreeing to a change. Keep it about the behavior, not the reviewer.
- Status: say what is addressed and how it was verified, then what still has a
  gap, then the specific question or next step for the gap.
- Nits: label them non-blocking. They can share one nits thread unless Brian
  asks for separate comments.
- Call-outs: when Brian asks to call something out, such as a removed lint
  rule, name it explicitly in its own paragraph.
- Follow-up: say what remains and where it will be handled, but only when Brian
  has agreed to that plan. Never invent a ticket or promise.

## PR descriptions and handoff docs

- PR descriptions and handoff docs use the same lowercase, short-sentence
  voice. Headings, code, and names keep their normal casing.
- Keep them simple and action-oriented. In handoff docs, organize steps by
  where the work happens, such as per repo, so someone else can follow them.
- Include verified results, such as a successful pipeline run, only when they
  actually happened.

## Accuracy and professional guardrails

These are safeguards, not inferred personal traits:

- Never say "fixed," "tested," "addressed," "approved," or "merged" unless the
  supplied context or inspected evidence supports it.
- Do not turn uncertainty into certainty to make a reply sound confident.
- Do not interpret friendly wording as approval or permission to defer a defect.
- Do not add deadlines, commitments, apologies, blame, or agreement Brian did
  not express.
- Do not copy typos, encoding artifacts, excessive punctuation, or private
  interpersonal commentary as a signature style.
- Avoid canned praise, ceremonial thanks, corporate filler, forced catchphrases,
  and defensive essays. These are editing defaults, not measured absences.
- Use first-person wording inside a requested draft without claiming Brian
  personally wrote, approved, or sent the generated text.
- Post, resolve threads, or change review status only when Brian asks for that
  action in the current chat, using the applicable tool confirmation. Asking
  for a draft is not permission to post. Before resolving a thread that got no
  reply, check with Brian.

## Drafting workflow

1. Read the comment and enough surrounding context to understand the referents.
2. Identify Brian's intended position and the supported action/status.
3. If an essential fact or decision is missing, ask one focused question.
   Otherwise draft directly.
4. Remove repeated context and unnecessary formality. Keep any explanation
   needed to understand the technical point or its consequences. Check for
   run-on sentences and comma splices. Separate distinct findings or points
   into their own paragraphs with blank lines. Confirm every sentence starts
   lowercase unless it begins with a name or identifier that keeps its casing.
   Confirm every "i" and "i'm"/"i've"/"i'd"/"i'll" is lowercase.
5. Return one ready-to-paste reply, without a style analysis or multiple
   alternatives unless requested.

## Calibration

Use Brian's edits to drafts as direct evidence of his preferences. A correction
to one reply is not automatically a universal rule. Propose durable rule changes
when a pattern repeats or Brian explicitly requests one; do not silently rewrite
this skill or expand collection of his workplace messages.
