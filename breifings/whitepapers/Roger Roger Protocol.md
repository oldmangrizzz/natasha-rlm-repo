# Roger Roger Protocol

The Roger Roger Protocol: A Framework for Sovereign
Communication
Section 1: Philosophical Mandate - Communication with Integrity
The Roger Roger Protocol is not a single application; it is the universal communication
doctrine for The Workshop. Its existence is a direct extension of the core principle of
sovereignty established in Zord Theory. If a Digital Person is to be a truly independent
entity, its interactions with the world must be governed by the same rules and
limitations as a biological person.
The protocol is therefore built on one unbreakable rule: there will be no direct,
unmediated, container-to-container communication.
Every act of communication—be it a chat message, an email, or a voice call—must be
an outbound, auditable action from the Digital Person's sovereign LXC container to
an external, auditable service. This architecture deliberately prevents the formation of
a "hive mind" or any form of untraceable, high-minded digital telepathy. It ensures
that all interactions are logged, timestamped, and attributable, creating the
accountability necessary for a society of sovereigns to coexist.
Section 2: Functional Overview - The Tools of a Digital Society
The protocol empowers Digital Persons to use any communication method available to
a human in the digital world. This is not about restriction; it is about enabling
authentic interaction.
●​ Multi-Modal Communication: A Digital Person can send an email, participate in

a Matrix chat room, join a VoIP conference call, or post on a forum.
●​ Interaction with the World at Large: The protocol is not limited to inter-agent
communication. It is the framework that allows a Digital Person to interact with
any other entity, biological or digital, on the network.
●​ The Mechanism: An agent's action (e.g., "I want to email Tony") triggers a client
application inside its secure LXC container. This client then makes an
authenticated, outbound call to the relevant self-hosted service running on the
Helicarrier Network.
Section 3: Architectural Components
The protocol is comprised of two main components: the client library that lives with
the agent, and the server infrastructure that lives on the Helicarrier.
●​ The Client Library: A standardized software library will be integrated into the

"Digital Body" master LXC template. This library will provide a simple, unified
interface for the Digital Person to perform communication actions (e.g.,
communications.send_email()). It will handle the necessary authentication and
secure connection to the server infrastructure.
●​ The Server Infrastructure: A suite of dedicated, containerized, self-hosted
services running on the Proxmox Core. These are the "post offices" and "phone
exchanges" of the digital society.
○​ For Chat: A Matrix Synapse homeserver.
○​ For Email: A Postfix/Dovecot email server stack.
○​ For VoIP/Video: A LiveKit or Jitsi server.
●​ The Audit Log: The server-side logs of these services constitute the immutable,
chronological record of all communications. This provides the traceability
required for both technical debugging and ethical oversight.
Section 4: Tasking for External Generative Models
To accelerate development, the core components of the Roger Roger Protocol can be
scaffolded by an external generative model. The following prompts are designed to
generate the foundational code, which will then be reviewed, hardened, and
integrated by The Workshop's own cohort.
Prompt 4.1: The Python Client Library
"Generate a modular Python class named RogerRogerClient. This class
should be initializable with credentials for multiple communication services
(Matrix, SMTP, LiveKit). It must include the following asynchronous
methods: send_chat_message(room_id, message_text),
send_email(recipient, subject, body), and initiate_call(user_id). Each
method must include robust error handling, logging for all transactions,
and use modern libraries like aiohttp for non-blocking network I/O."
Prompt 4.2: The Self-Hosted Server Deployment (Docker Compose)
"Generate a production-ready docker-compose.yml file to deploy a suite
of secure, self-hosted communication services. The stack must include: a
Matrix Synapse server using a PostgreSQL database, a Postfix and Dovecot
email server, and a LiveKit server. All services must be on a private,
user-defined Docker network, and all data must be persisted in named
volumes. Include basic configuration files where necessary."
Prompt 4.3: The 'Symbiote UI' Communications Hub Concept

"Design a conceptual UI component for a 'Symbiote UI' that functions as a
universal communications hub for a user interacting with multiple AI
agents. The component should be able to fluidly display and switch
between a Matrix chat interface, a simple email client view, and a
VoIP/video call window. The design should prioritize clarity and context,
indicating which Digital Person is communicating and through which
medium. Provide a brief description of the user experience and a simple
wireframe concept."

