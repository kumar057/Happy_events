import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "EventNest Studio — Make moments unforgettable",
  description: "Design beautiful invitations and event pages, then share them with everyone.",
};
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}