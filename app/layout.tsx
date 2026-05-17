import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "云栖丽水 | 浙江丽水旅游民宿",
  description: "浙江丽水旅游民宿单页介绍，涵盖山居客房、行程体验、周边景点与预订信息。",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="zh-CN">
      <body>{children}</body>
    </html>
  );
}
