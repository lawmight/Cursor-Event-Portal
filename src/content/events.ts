import { CursorEvent } from '@/lib/landing-types';

/** Landing-page event cards — populate when you create events for your community. */
export const events: CursorEvent[] = [];

export const upcomingEvents = events.filter((e) => e.status === 'upcoming');
export const pastEvents = events.filter((e) => e.status === 'past');
export const eventLinks = events
  .filter((e) => e.lumaUrl || e.portalPath)
  .sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime());
