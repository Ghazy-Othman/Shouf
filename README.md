# Shouf App Summary

## What is Shouf ?
**Shouf** is an intelligent advertising platform that connects users and vendors, allowing businesses to publish, manage, and optimize ads — powered by AI moderation, suggestion, and tagging tools.

## Main User Roles
- **User:** Can browse, filter, and interact with ads. Can also become a vendor to publish their own ads.
- **Vendor:** Can create and manage ads, choose subscription plans, and access AI-powered ad improvement tools.

## Core Features
- User and Vendor account system with role-based access.
- “Become a Vendor” flow to upgrade normal users.
- Vendor dashboard to manage ads (create, update, delete).
- Ad filtering and tag-based categorization.
- Plan system for ad publishing (Starter / Pro AI).
- User profile management (update info, change password, sign out).
- Multi-language and responsive UI.

## AI Features
1. **Image & Text Moderation (PicPurify / Sightengine):**  
   Ensures all ad content (images and descriptions) are free of unwanted or harmful material before publishing.

2. **Ad Optimization & Suggestion (Gemini):**  
   Uses Google Gemini with predefined prompts to enhance and correct ad titles and descriptions for Pro AI users.

3. **Smart Tag Suggestion (FastAPI + all-Mini-LM-v2):**  
   Allows users to suggest new tags. The system calculates cosine similarity between existing tags and new ones using a FastAPI service to ensure uniqueness before acceptance.
