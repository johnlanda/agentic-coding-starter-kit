# PRD Template

Copy this template when creating a new PRD. Include sections based on size (XS, S, M, L, XL).

---

# {{TITLE}}

**Slug:** `{{SLUG}}`  
**Status:** `draft | review | approved | active | closed`  
**Size:** `XS | S | M | L | XL`  
**Author:** {{YOUR_NAME}}  
**Created:** {{DATE}}  
**Last Updated:** {{DATE}}

**Stakeholders:**
- {{ROLE}}: {{NAME}} ({{EMAIL}})
- Product Manager
- Engineering Lead
- Design Lead (if UI feature)

---

## 1. Problem & Context

**Current Situation:**
- What's broken or missing?
- How often does this problem occur?
- Who is most affected?

**Impact:**
- How does this affect users?
- How does this affect the business?
- What happens if we don't fix this?

**Why Now?**
- What's changed?
- Is there urgency?
- Why prioritize this over other work?

**Example:**
> Users creating accounts receive a confirmation email but 40% never verify because the link expires after 24 hours. This limits signups and creates support tickets. We're losing conversion opportunities, especially for time-zone-shifted users who receive email overnight.

---

## 2. Desired Outcome

**Vision:**
- What should change?
- How will success feel?
- What's the win?

**Goals:**
- Primary goal
- Secondary goals (if any)

**Example:**
> Users should be able to verify their email account without time pressure. Increase email verification rate from 60% to 90% within 4 weeks of launch. Reduce "email not verified" support tickets by 70%.

---

## 3. Proposed Solution

**High-Level Approach:**
- What's the solution in 1-2 paragraphs?
- Why this approach over alternatives?

**Key Decisions:**
- Technical approach (e.g., token-based, magic link, OTP)
- User experience (e.g., in-email link vs. app UI)
- Security considerations (e.g., token expiration, rate limiting)

**Alternative Approaches (and why we didn't choose them):**
1. {{APPROACH}} — Rejected because {{REASON}}
2. {{APPROACH}} — Rejected because {{REASON}}

**Example:**
> Use time-unlimited verification tokens with one-time-use mechanism. Users click an email link that immediately verifies their account. Tokens are stored in a database table and marked as used after one verification. No expiration time-based verification, only one-time use.
>
> Alternative: OTP codes — Would require SMS integration and additional complexity. Rejected to keep implementation scope small.

---

## 4. User Stories {{(S+)}}

Format: "As a {{WHO}}, I want {{WHAT}}, so that {{WHY}}"

**Primary User Stories:**
- [ ] As a new user, I want to verify my email by clicking a link, so I can start using my account immediately
- [ ] As an existing user with an unverified email, I want to request a new verification link, so I can verify my old account
- [ ] As a support agent, I want to manually verify a user's email, so I can help users who lose access to their email

**Edge Case Stories:**
- [ ] As a user, I want to resend the verification email if I didn't receive it, so I can complete signup
- [ ] As a user, I want clear error messaging if my verification link is invalid, so I understand what went wrong

---

## 5. Feature Specification {{(M+)}}

**Happy Path (Primary Flow):**
1. User signs up with email/password
2. Confirmation email sent (no delay)
3. User clicks verification link in email
4. Token validated (must exist, not previously used)
5. Account marked as verified
6. User redirected to app with success message

**Edge Cases & Error Handling:**
- Link already used: Show "Email already verified" message
- Link invalid/tampered: Show "Invalid verification link" message
- User unverified after 30 days: Prompt to request new link
- User resends link: Create new token, invalidate old (optional)

**API Changes (if applicable):**

```
POST /api/v1/auth/verify-email
{
  "token": "{{TOKEN}}"
}

Response (200):
{
  "success": true,
  "message": "Email verified successfully",
  "user": { "id": 123, "email_verified": true }
}

Response (400):
{
  "success": false,
  "error": "INVALID_TOKEN",
  "message": "Verification link is invalid or has been used"
}
```

**Database Changes:**
- Add `email_verified` (boolean) to users table
- Create `verification_tokens` table with: token, user_id, created_at, used_at

**UI Changes:**
- Add "Verify Email" page (accessed via email link)
- Add "Resend Verification Email" button to onboarding flow
- Show email verification status in account settings

---

## 6. Success Metrics {{(S+)}}

**Primary Metrics:**
- Email verification rate: Target 90% (current: 60%)
- Time-to-verification: Target <5 minutes (current: varies, 24h+ for delayed verification)
- Verification abandonment rate: Target <5% (current: 15%)

**Secondary Metrics:**
- Support tickets for "email not verified": Target 70% reduction
- User completion rate (signup → verification → first action): Target 85%
- Email deliverability rate: Monitor for bounces (target >99%)

**Measurement Plan:**
- Track in analytics: page views, clicks, conversions
- Set up Datadog alerts for verification failure rates
- Weekly review of metrics for 4 weeks post-launch

---

## 7. Timeline & Milestones {{(M+)}}

**Phased Approach (if L/XL):**

**Phase 1: Core Verification (Week 1-2)**
- [ ] Database migration (add email_verified, verification_tokens table)
- [ ] Backend API endpoint (/auth/verify-email)
- [ ] Email template and sending logic
- [ ] Unit tests

**Phase 2: Frontend & UX (Week 2-3)**
- [ ] Verification page component
- [ ] Success/error messaging
- [ ] Error handling & edge cases
- [ ] Integration tests

**Phase 3: Testing & Polish (Week 3-4)**
- [ ] End-to-end testing (signup → verification)
- [ ] User acceptance testing
- [ ] Performance testing (token lookup speed)
- [ ] Deploy to staging

**Phase 4: Launch & Monitor (Week 4+)**
- [ ] Deploy to production
- [ ] Monitor metrics for 2 weeks
- [ ] Support team training
- [ ] Iterate based on user feedback

**Milestones:**
- ✓ Acceptance Criteria: All unit tests passing
- ✓ Staging Ready: E2E tests green, no critical bugs
- ✓ Launch Criteria: Load tested, monitoring configured, runbook ready
- ✓ Success: 90% verification rate achieved

---

## 8. Scope: In & Out {{(S+)}}

**In Scope:**
- Time-unlimited verification tokens
- One-time-use mechanism
- Email link-based verification
- Resend verification email option
- Basic security (token validation)

**Out of Scope (Future PRDs):**
- SMS verification (alternative method)
- Two-factor authentication
- Email-change verification flow
- Magic links for passwordless login (separate feature)
- OAuth/SSO integration (separate feature)

---

## 9. Assumptions & Dependencies {{(M+)}}

**Assumptions:**
- Users have valid email addresses (frontend validation assumed)
- Email delivery is reliable (99%+ deliverability)
- Users will check email within reasonable timeframe (no expiration pressure)
- Database migration tool is available (Alembic / migrate)

**Dependencies:**
- Depends on {{WORK}} being completed first
- Requires {{RESOURCE}} to be available
- Blocks {{DOWNSTREAM_WORK}}

**Example:**
- Depends on #102 "Email service integration" (need SMTP setup)
- Requires DBA approval for schema migration
- Blocks #115 "Account verification in API" (awaits this implementation)

---

## 10. Risks & Mitigation {{(L+)}}

| Risk | Severity | Mitigation |
|------|----------|-----------|
| Email delivery failures | Medium | Test with multiple providers, monitor bounces, fallback to resend flow |
| Token collision/guessing | High | Use secure random generation (32+ bytes), rate limit token creation |
| Performance impact on login | Low | Index on verification_tokens.token and users.id, benchmark queries |
| Rollback complexity | Medium | Keep old flow working in parallel for 1 week, gradual rollout |

---

## 11. Open Questions {{(M+)}}

**Before Approval:**
- [ ] Can we reuse existing email infrastructure or build new?
- [ ] What's the token generation strategy (JWT, cryptographic random)?
- [ ] Should we notify users when email is verified (optional)?
- [ ] Do we need to handle corporate domain blocklists?

---

## 12. Sign-Off

**Product Manager:** ___ Date: ___  
**Engineering Lead:** ___ Date: ___  
**Design Lead (if applicable):** ___ Date: ___

---

## Appendix: Design Mockups {{(L+)}}

Attach wireframes or design mockups:
- Verification email template
- Verification success page
- Error message examples
- Onboarding flow with verification step

Link to wireframe: `/wireframe` skill results

---

## Appendix: Technical Deep-Dive {{(XL)}}

For complex features, include:
- System architecture diagram
- Database schema
- API contract (OpenAPI spec)
- Implementation checklist
- Known limitations & future work
