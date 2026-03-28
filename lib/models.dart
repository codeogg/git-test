enum ChatType {
  individual,
  group,
  announcement,
}

class Chat {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String? avatarUrl;
  final ChatType type;
  final bool isPinned;
  final bool isRead;
  final bool isOnline;

  Chat({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.avatarUrl,
    this.type = ChatType.individual,
    this.isPinned = false,
    this.isRead = false,
    this.isOnline = false,
  });
}

final List<Chat> mockChats = [
  Chat(
    name: 'Sarah Jenkins',
    lastMessage: "The quarterly projections are looking excellent. Let's review the final deck.",
    time: '09:42 AM',
    unreadCount: 3,
    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDg73FlsUqJbXq_FeEwmlULfMfJQaDJUXhPX4iM3qU6ejBMl6m5tNzQiTcPkRPPoBD4T8-g_HWS7JJDEQ1w_ky-taOW1mxqeb2ESrTlRJV2zggGhD-78hPJdqDw1jkmF6YUZRY6dxBX0Cs08L1ROHRn-hiSfCsSKRNW6cD785ADXpkddHS7hH_AU5Woxzji0NaB01I7ngwhgRICWLxN3QiSRuWta37uPg_wSH9DiN0NMkxWyUqdYupMTzcrxQCi7Ox_wOV3mls0lwY',
    isOnline: true,
  ),
  Chat(
    name: 'Product Strategy Sync',
    lastMessage: 'Marcus: Meeting moved to the glass conference room.',
    time: 'Yesterday',
    type: ChatType.group,
    isRead: true,
  ),
  Chat(
    name: 'Director David',
    lastMessage: 'Please update the risk assessment for Project Aurora.',
    time: 'Mon',
    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDx2Q8Zb2bMfdjGVW3ayZvJb5MOqsQoER9ViSbZbwnId16C3mYULsZAwhHSwODeX2Ro4oLR_B_2Jj9KhLJmLRbYONL0l4dBMUHMcCoA_rYPZDHWDrTZVenXIZ-vf6jwaeZjxotwKZc5AOGC9DaVJRxYOFr72E5nHxHu-Gzlc8_S-lpeYJNOQcHvmTY6DGfSkMZ4GJbGU-wFdARVan1UGhQHhQbUNq-yd8Zn2F0ftr0N9-H2nDe5rTRNxbt1XwyPs7W1GMHT2GRLLPQ',
    isPinned: true,
  ),
  Chat(
    name: 'Elena Rodriguez',
    lastMessage: 'The brand assets have been uploaded to the shared drive.',
    time: '2d',
    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAwzpmWUEF_PFppUVKjWCMftO2UQzTjYPZ6E1BLGOGH6h3lkVoiN0-aPxxWtJlXt30fNiYZyLgnzHIL40r9XR1ZUGEjiPRnfgu7XPb2yFH5F-ZmA7bbD_DrS7fxFkUyY2Hof_Pq-rSd5bNiQolH3WGBGn3Q9y0kg8HYzmb4RpqjzGqnVGj0kP7ex-vm18U8SGGAsYWFlnfy-8A8qX_vCCBrRsVjPbIjJJapO77gBdWtE2GNuPn8lFQoQKHm3iLd04hOvnSlK7LgEtg',
    isRead: true,
  ),
  Chat(
    name: 'Company Announcements',
    lastMessage: 'Welcome to our newest cohort of summer interns!',
    time: 'Aug 14',
    type: ChatType.announcement,
  ),
  Chat(
    name: 'Michael Chen',
    lastMessage: 'Can you check the PR for the dashboard refactor?',
    time: 'Wed',
    unreadCount: 1,
    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCOXLeRS3qpsIQV9OcCzd3u2L5RZSvQRnGfx-dxm8OXfDWTOq6G1p7Nt0sjS6N_T7V6MFXqFnzg-bJ-RiSBlY2_6P5OEIBpRhax8cVDV9oSHX_7tBebwWuv18Oh4jk82fGnRl1UPVx7d486-txevw-ioFSFcxBSTxNSlxFBv-MdCvIK2InNzFENZndwksJGHyzrcO3d1aUrYxM5sBvqiHM3xJVCOEn_FD_DblaMzFrxJgjG78sD8wakprLEZ9anSZ0Y7LgvLBFsi3Y',
  ),
];
