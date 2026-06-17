export const siteConfig = {
  communityName: "Cursor",
  communityNameLocal: "",
  city: "",
  country: "",
  siteUrl: process.env.NEXT_PUBLIC_SITE_URL || "http://localhost:3000",
  brandImagePath: "/cursor-cube.svg",
  lumaUrl: "https://lu.ma/cursor",
  cursorCommunityUrl: "https://cursor.com/community",
  defaultLocale: "en",
  locales: ["en"],
  footerTagline: "Built with Cursor",
  defaultTimezone: "UTC",
  venueAddressPlaceholder: "e.g., 123 Main Street",
  defaultActiveEventSlug: null as string | null,
  easterEggEventSlug: null as string | null,
} as const;

export type SiteConfig = typeof siteConfig;

export function communityDisplayName() {
  const local = siteConfig.communityNameLocal.trim();
  return local ? `${siteConfig.communityName} ${local}` : siteConfig.communityName;
}

export function communityFullTitle() {
  return `${communityDisplayName()} — Community Meetups`;
}

export function communityDescription() {
  if (siteConfig.city) {
    return `${siteConfig.city}'s ${siteConfig.communityName} community. Join us for hands-on AI-powered development meetups, workshops, and demos.`;
  }
  return `Join the ${siteConfig.communityName} community for hands-on AI-powered development meetups, workshops, and demos.`;
}

export function communityPortalName() {
  return `${communityDisplayName()} Portal`;
}

export function communityOrganizersName() {
  return `${communityDisplayName()} community organizers`;
}

export function isEasterEggEventSlug(slug: string | null | undefined) {
  return !!siteConfig.easterEggEventSlug && slug === siteConfig.easterEggEventSlug;
}
