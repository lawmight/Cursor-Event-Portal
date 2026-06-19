import { CursorEvent } from '@/lib/landing-types';

/** Landing-page event cards — populate when you create events for your community. */
export const events: CursorEvent[] = [
  {
    id: 'tahiti-meetup-2026',
    title: 'Cursor Community Meetup — Tahiti',
    date: '2026-07-15', // TODO: confirm date
    displayDate: 'July 2026 · Papeete', // TODO: update when date is locked
    description:
      'The first Cursor community gathering in French Polynesia. Builders, founders, and curious developers — come build with AI, share workflows, and connect with the local tech community.',
    location: 'Papeete, French Polynesia',
    // lumaUrl: 'https://lu.ma/your-event-slug', // TODO: add when Luma page is live
    portalPath: '/tahiti-meetup-2026',
    status: 'upcoming',
  },
];

export const upcomingEvents = events.filter((e) => e.status === 'upcoming');
export const pastEvents = events.filter((e) => e.status === 'past');
export const eventLinks = events
  .filter((e) => e.lumaUrl || e.portalPath)
  .sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime());
