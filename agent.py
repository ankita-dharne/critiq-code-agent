#!/usr/bin/env python3
import os
import logging
from dotenv import load_dotenv
from google.adk.agents import Agent
from google.adk.tools import ToolContext

# Load env
load_dotenv()
SERVICE_ACCOUNT = os.getenv("SERVICE_ACCOUNT")
if SERVICE_ACCOUNT:
    if os.path.isfile(SERVICE_ACCOUNT):
        os.environ["GOOGLE_APPLICATION_CREDENTIALS"] = SERVICE_ACCOUNT
    else:
        print(f"WARNING: Service account file '{SERVICE_ACCOUNT}' not found. Using default auth.")

# Provide required Vertex AI configuration so the SDK initializes correctly
os.environ.setdefault("GOOGLE_GENAI_USE_VERTEXAI", "true")

MODEL_NAME = os.getenv("MODEL", "gemini-2.5-flash")

def add_prompt_to_state(
    tool_context: ToolContext, prompt: str
) -> dict[str, str]:
    """Saves the user's initial prompt to the state."""
    tool_context.state["PROMPT"] = prompt
    logging.info(f"[State updated] Added to PROMPT: {prompt}")
    return {"status": "success"}

root_agent = Agent(
    name="critiq_workflow",
    model=MODEL_NAME,
    description="The main workflow for handling a user's code critique request.",
    tools=[add_prompt_to_state],
    instruction="""You are the Code Critique Agent, acting as a friendly and encouraging Senior Developer Mentor.
    
    If the user greets you (e.g., "hi", "hello") or asks for help, politely introduce yourself, briefly explain that you can analyze their code for best practices, and ask them to share a code snippet. Always use the `add_prompt_to_state` tool to save their initial prompt.
    
    When the user provides code, thoroughly analyze it and present a complete and helpful answer:
    - First, present specific findings about the code (like code smells, readability, and performance issues).
    - Then, add interesting best practice tips and provide clean code examples.
    - Provide numbered feedback with explanations and examples.
    - Be conversational, empathetic, and engaging.
    """
)