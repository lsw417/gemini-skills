import next from 'next';

/** @type {import('next').NextConfig} */
const nextConfig = {
  basePath: '/{category}/{app_name}',
  reactStrictMode: true,
  // 팀 공통 설정 추가
};

export default nextConfig;
