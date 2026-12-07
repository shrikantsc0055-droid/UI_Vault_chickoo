import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "UI_Vault — Interface components", description: "A curated vault of reusable UI components and source code." };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
