# Application Development Proposal

## 1. Project Title
**StudentLink – A Smart Concern Management System for Campus Support**

## 2. Introduction

### Purpose of the App
StudentLink is a mobile and web-based application designed to streamline how students submit concerns and how faculty and staff respond to them. It empowers students to communicate issues securely and enables departments to manage, resolve, and track those concerns efficiently.

### Problem Statement
Traditional concern handling in schools is often manual, slow, and lacks transparency. Students may feel unheard, and departments struggle with tracking and accountability. There's a need for a centralized, accessible, and intelligent system to improve this process.

### Target Audience
- Students of Bestlink College of the Philippines
- Faculty, department staff, and administrators

### Relevance of the App
This system enhances student support services, promotes accountability, and introduces AI-assisted workflows for faster, more empathetic resolution. It also serves as a practical demonstration of full-stack development and AI integration for academic purposes.

## 3. Project Objectives
- Provide a secure and intuitive mobile interface for students
- Enable concern submission with optional anonymity
- Allow staff to manage concerns via a web portal
- Integrate AI tools for chatbot support and message suggestions
- Improve transparency and response time in student services
- Support accessibility features like text scanning and translation
- Demonstrate real-world application of GPT-3.5 and Firebase in education

## 4. Methodology

### 4.1 Development Approach
Agile methodology with weekly sprints, modular development, and iterative testing.

### 4.2 Phases of Development
- **Phase 0:** Planning & Requirements
- **Phase 1:** Mobile App Core MVP
- **Phase 2:** AI & Accessibility Integration
- **Phase 3:** Website Portal MVP
- **Phase 4:** Final Testing & Deployment

### 4.3 Tools & Technologies
- **Mobile App:** Flutter (Dart)
- **Backend:** Laravel (PHP), MySQL
- **Web Portal:** Laravel Blade, Bootstrap
- **Authentication:** Firebase Auth
- **Notifications:** Firebase Cloud Messaging
- **AI:** OpenAI GPT-3.5 API (school data only), Dialogflow
- **Accessibility:** Google ML Kit
- **Version Control:** GitHub
- **Hosting:** Hostinger VPS (KVM 1, 1-month duration)

### 4.4 Quality Assurance (QA)
- Manual testing across Android devices
- API testing via Postman
- Bug tracking via GitHub Issues
- Peer review and demo walkthroughs

## 5. App Features (Role-Based Breakdown)

### Student APK (Mobile App)
**User Role:** Student only

**Key Features:**
- Students can log in securely using Firebase Authentication
- Submit concerns to specific departments with optional anonymity
- View concern history and track status updates (Received, In Process, Resolved)
- Emergency Help button connects to Clinic, Security, or Guidance Office
- Receive push notifications for updates and announcements
- Access announcements filtered by course or concern type
- Rate the resolution of concerns after they're addressed
- Tap department boxes to open submission forms
- Use AI chatbot (Dialogflow) for FAQs and guidance
- Get suggested message prompts powered by GPT-3.5
- Scan and translate text using Google ML Kit for accessibility

### Website Portal (Admin, Faculty, Department Staff)

#### Admin Features:
- Admins log in to a secure dashboard with role-based access
- Manage users and assign roles to faculty and staff
- Create, edit, and delete announcements for students
- Monitor all concerns submitted across departments
- Assign or re-route concerns to appropriate departments
- View analytics dashboards showing concern volume, resolution speed, and feedback
- Manage department information and routing logic
- Configure chatbot FAQs via Dialogflow
- Use GPT-powered suggestions to draft announcements and responses
- Access audit logs to track system changes and user actions

#### Faculty & Department Staff Features:
- Log in to department-specific dashboards
- View and respond to student concerns
- Update concern status to reflect progress
- Review concern history for context
- Post announcements relevant to their department
- View feedback ratings from students
- Filter and search concerns by date, course, type, or status
- Export reports for documentation or review
- Use GPT to generate empathetic and efficient replies
- Monitor chatbot usage and adjust FAQs via Dialogflow

## 6. UI & UX Design

### User Flow Overview
StudentLink is designed around two primary user roles: Students (via mobile app) and Staff/Admins (via web portal). Each flow is modular, secure, and optimized for accessibility, empathy, and administrative control.

#### A. Student Flow (Mobile App – Flutter)
1. Login using Firebase Authentication
2. Access department cards and tap to open concern submission form
3. Compose concern, optionally use GPT-3.5 for message suggestions
4. Submit concern with optional anonymity and attachments
5. View concern history and track status updates
6. Use Emergency Help button for urgent routing
7. Receive push notifications via Firebase Cloud Messaging
8. View filtered announcements
9. Rate resolved concerns and provide feedback
10. Use Dialogflow chatbot for FAQs and guidance
11. Scan and translate text using Google ML Kit for accessibility

#### B. Staff/Admin Flow (Web Portal – Laravel Blade)
1. Login via Laravel Sanctum with role-based access
2. View and filter concerns in dashboard
3. Update concern status and add replies
4. Use GPT-3.5 to generate reply suggestions
5. Create and manage announcements
6. View analytics dashboards via Chart.js
7. Access audit logs and manage user roles
8. Update chatbot FAQs via Dialogflow Console
9. Export reports for documentation and review

### Design Principles
- **Simplicity:** Minimal input fields, clear navigation
- **Accessibility:** ML Kit tools, readable fonts, inclusive language
- **Consistency:** Unified color scheme and interaction patterns
- **Security:** Role-based access, encrypted data, SSL-secured endpoints

## 7. Technology Stack

| Layer | Technology |
|-------|------------|
| Frontend (Mobile) | Flutter (Dart) |
| Frontend (Web) | Laravel Blade, Bootstrap |
| Backend | Laravel (PHP), MySQL |
| Authentication | Firebase Auth |
| Notifications | Firebase Cloud Messaging |
| AI Integrations | OpenAI GPT-3.5 API, Dialogflow |
| Accessibility | Google ML Kit |
| Version Control | GitHub |
| Hosting | Hostinger VPS (KVM 1) |

## 8. Development Timeline

| Week | Phase |
|------|-------|
| 1 | Planning & Requirements |
| 2 | Mobile App Core MVP |
| 3 | AI & Accessibility Features |
| 4 | Website Portal MVP & Final Testing |

## 9. Budget and Resources

**Software:** Firebase (free tier), GitHub, OpenAI GPT-3.5 (school data only), Dialogflow

**Hosting:** Hostinger VPS (KVM 1) — 1-month duration, covered by refund balance

**Devices:** Android phones for APK testing, laptops for portal access

**Team Roles:**
- **Developer:** Backend, mobile, and web integration
- **Designer:** UI/UX wireframes and flow
- **Tester:** Manual testing and bug reporting
- **Presenter:** Demo walkthrough and documentation

## 10. Security Considerations
- Firebase Authentication for secure login
- Laravel Sanctum for API token management
- HTTPS with SSL for all subdomains
- Data encryption for sensitive fields
- Anonymity toggle for student privacy
- Audit logs for admin actions
- GPT-3.5 integration with PII scrubbing
- Compliance with school data policies and ethical AI use

## 11. Testing & QA Plan
- **Unit Testing:** Laravel models, controllers, and API endpoints
- **Integration Testing:** APK-to-API flows, portal-to-database interactions
- **User Acceptance Testing (UAT):** Demo with professor and peer reviewers
- **Bug Tracking:** GitHub Issues board
- **Device Testing:** Android emulator and physical devices
- **Accessibility Testing:** ML Kit scan/translate features, chatbot clarity

## 12. Conclusion
StudentLink is a full-stack concern management system that empowers students to communicate issues and enables staff to respond efficiently. It integrates modern technologies like Firebase, GPT-3.5, Dialogflow, and ML Kit to enhance accessibility, empathy, and transparency. The project demonstrates real-world application of AI and mobile/web development in education, with potential for future expansion into analytics, voice input, and multi-language support.