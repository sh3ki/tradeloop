# TradeLoop

> A peer-to-peer marketplace app for trading, selling, and discovering second-hand goods locally.

---

## Overview

TradeLoop is a Flutter mobile marketplace where users list items for sale or trade, browse listings by category and location, make offers, and complete deals through an in-app chat. It focuses on local discovery and trust — buyer and seller profiles include ratings, transaction history, and verified location.

---

## Problem

General classifieds apps are cluttered with scam listings, have poor mobile UX, and don't distinguish between sellers who want cash only and those open to trades. Peer-to-peer commerce deserves an app built mobile-first with real-time messaging and structured offer flows.

---

## Solution

TradeLoop focuses on trusted local commerce. Listings specify if the seller wants cash, trade, or both. Offers are structured (counter-offer supported), messaging is real-time via Supabase Realtime, and both parties rate the transaction — building a seller/buyer reputation over time.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart) |
| Auth | Supabase Auth (email + Google OAuth + phone OTP) |
| Database | Supabase PostgreSQL |
| Real-time Chat | Supabase Realtime |
| Storage | Supabase Storage (listing photos) |
| Edge Logic | Supabase Edge Functions (Deno) |
| State | Riverpod |
| Navigation | GoRouter |
| Location | geolocator + geocoding |
| Payments | Pay (Google Pay / Apple Pay — placeholder flow) |
| Push | flutter_local_notifications + Supabase webhooks |

---

## Features

**Core**
- Create listings: up to 8 photos, title, description, category, asking price, trade preference (Cash / Trade / Both), condition, and location
- Browse listings by category, distance radius, price range, and deal type
- Save listings to a watchlist with price-drop notification
- Make structured offers: cash offer, trade proposal, or counter-offer
- Offer flow: Pending → Accepted / Declined / Countered → Completed
- In-app real-time chat per deal thread (between buyer and listing)
- Listing expiry: auto-marked stale after 30 days with re-list prompt

**Backend & Infrastructure**
- Supabase Auth with email/password, Google OAuth, and SMS OTP for phone verification; verified phone increases seller trust badge score
- Supabase PostgreSQL schema: `listings`, `offers`, `messages`, `users`, `ratings`, `watchlist_items` — all tables protected by Row Level Security
- RLS rules: a message can only be created in a thread tied to the message author's offer; only listing owner can update listing status
- Supabase Realtime subscription on `messages` table filtered by `thread_id` — live message delivery without polling
- Supabase Storage for listing photos: images stored at `/listings/{listingId}/{index}` with 10 MB per-image limit enforced in Storage rules; CDN URL returned for rendering
- Supabase Edge Function `offer-accepted-hook`: fires on UPDATE to `offers.status = 'accepted'` — marks competing offers on the same listing as `withdrawn`, notifies affected buyers, creates a `deal` record
- Supabase Edge Function `price-drop-notifier`: runs on UPDATE to `listings.price` — queries `watchlist_items` for that listing, writes push payload to `pending_notifications` table
- Supabase Edge Function `listing-expiry-cron`: daily cron — marks listings older than 30 days without a completed deal as `stale`, sends re-list prompt to seller
- Supabase webhooks forward database events to the Edge Functions via the built-in webhook system

**Trust & Ratings**
- Mutual rating after a deal: 1–5 stars with optional text review, stored per transaction
- Seller and buyer aggregate rating scores displayed on profile
- Transaction count badges (5+, 25+, 100+ trades)
- Report listing flow: Edge Function routes report to a moderation queue

**UX & Discovery**
- Map view of listings within desired radius using geolocator + Google Maps SDK
- Distance label on every listing card (e.g., "2.3 km away")
- Listings feed with infinite scroll and cursor-based pagination
- Price negotiation chat templates: quick-reply buttons with common offer phrases
- Offline watchlist cache in Riverpod; full refresh on next app open

---

## Challenges

- Designing offer state transitions that handle concurrent buyers without race conditions in Supabase PostgreSQL
- Keeping real-time chat performant when a single user has dozens of active deal threads open simultaneously
- Supabase Storage CDN image delivery performance for listings with 8 images on lower-bandwidth connections

---

## Screenshots

_Browse Listings · Listing Detail · Offer Flow · Deal Chat_
