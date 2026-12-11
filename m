Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AA9606A325
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qDZgsXIg;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QHFYnVoZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45AEE40B33;
	Fri, 11 Dec 2026 12:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dmlz2qS3flbB; Fri, 11 Dec 2026 12:45:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B9F740AAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796993130;
	b=gu5R5SM9lioMPBtJFFWDEsElNDvbIVrhBwZBKxKjt4GtS51GKochVuaxWYvcXbFi3lke
	 cPkt08h6+gMgcfzZgWsRs3wqitZ1awGI5f+XP6X1xxHALsHAsEdK8Fv/+uPiTHk3vUxgK
	 mZLh49j7XtTR9nN13rz8RX0PmFPr56OoD7cUuXco4DuHdT+zEeQI8MjNHHpC6qA+5QGkY
	 373rIEoduHFh5gVoikS5YhwsZROKLuuea+wrd1ORSGQDQJ9LW6P8qwoGfbs7krsooh7Vd
	 hbgX55X5u9OWCPlZIfT5uU894ti6/1nYVXuDCXqpoUpvdyKFRM3GLWlnz6P9PT4Qn7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796993130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sHvEWZ2gzTxOSu1RK0ik4qCO9jQ5INYacXbHaFuvFJs=;
	b=V/SgRVHaG/jp2YeUcU4k42GOy1T3I++YzIYBZI2Dah8mUry9Sh8DxWKIShTO9UrI3SLm
	 RjJ+3p4FJXANuqh+lMJWkd7D0xtEshm9MJeYKns21sQRT/Rvg8hJzCkXCocdWd6Y3tveb
	 XCqX3LIZUheDALpBU7ppQhv+5vZksBwkhjdhgSX5PzM8pu/zc8hKE3buVmzf0E1o+hbun
	 wRgIwFiO4D5PqEThPLR/sEYt+8g197HXYFpFotkznwPRoGL80oQ/h4nRgjJvRE46Dm846
	 yEAAnM7EmpPxLC/uHpzKMI/qpSxEXu/xdYpt31JI9aEKkVfod5PrxazKBONl8wYgplw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796993130;
	bh=sHvEWZ2gzTxOSu1RK0ik4qCO9jQ5INYacXbHaFuvFJs=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qDZgsXIgFRFTk2Op93VO4fsmRKhu/b2s67Q4vbHVFK9F9L/uqMkezehlTmYlj983r
	 0be9yl3e31jNC7lUJ0Bu2+49954ulhNsWsFIin82X+SELorxqrK74LhMPXk4qDQkfp
	 mM8j4530cTSgtl8MOaDhp10oOClpDISfEJZHAyyXCWf8LFRTOXprt0TIV+pnKtNM5Q
	 ANJRZq658G8x/o7ipCa3baI9LJppA3VZ3ongIp/AK+0UpEgI12qmZQP6RN4sZnW2+k
	 Sf4LwvBm/wIx+5yWlJGonKfEXdxmokXaZxaNjE74sBlO6lmlz5AJ+qO5gT99TQpd6A
	 JXp2BhnxrOo0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B9F740AAB;
	Fri, 11 Dec 2026 12:45:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA48F762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:45:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DB89A81096
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:45:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TgQYRfSr5EHr for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:45:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B44B48097B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=QHFYnVoZ
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B44B48097B
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993127; x=1828529127; h=date:from:to:subject:message-id;
 bh=sHvEWZ2gzTxOSu1RK0ik4qCO9jQ5INYacXbHaFuvFJs=;
 b=QHFYnVoZBPPzO9pkFcd52Y44PRz/lzCK8ruCMuJKM5ddAtdUwZVyzEH6
 F59gbQHsGNW5MFk87U82VD+DnSWBgfgby+NOZsMK2PnMH0YXhfathu1bk
 0hm8UEfu3Ac58ypSY/aGVv9wLBOzwdja7zHnlvTJtRn/9Fo/3X2CWVsqK
 ukho3tkVLuKDKd6VtEhGetmYAimimXTdgyL+BtzUD/0jg1W5Ks7wlalhM
 7ahq/4eiSXGeH73SYBTW1YFngl0qq12BWrqPNGol8ft6RUq9WbYWaS13y
 roMZkssGD0LhL/Q/P90YZmLCR+bXcMB89eehcAinZ6vhSI48/9ON56Zze A==;
X-CSE-ConnectionGUID: bj+zWW0mRiuRwztvCj9wNg==
X-CSE-MsgGUID: S4eTQFTESQKUpq1+VP7e6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5918777"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5918777"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:45:26 -0800
X-CSE-ConnectionGUID: 3MPURV+NTOaucs2NnKpMAQ==
X-CSE-MsgGUID: UYMplecaS8q/5Hk/7IT6mA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16408305"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa009.jf.intel.com with ESMTP; 11 Dec 2026 04:45:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xc001-000000009I7-3TY3;
 Fri, 11 Dec 2026 12:45:21 +0000
Date: Fri, 11 Dec 2026 20:45:14 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:main] BUILD SUCCESS
 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
Message-ID: <20261211204514.EmZWpkzo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git main
branch HEAD: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40  Merge tag 'wireless-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless

elapsed time: 1264m

configs tested: 943
configs skipped: 33

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                             alldefconfig    gcc-16.2.0
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-14
alpha                                defconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2000-20261211    gcc-8.5.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261211    gcc-8.5.0
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261211    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261210    gcc-9.5.0  cocci
alpha                randconfig-r2102-20261210    gcc-10.5.0 cocci
alpha                randconfig-r2102-20261211    clang-24   cocci
alpha                randconfig-r2103-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261210    gcc-12.5.0 cocci
alpha                randconfig-r2108-20261211    gcc-8.5.0  cocci
alpha                randconfig-r2109-20261211    gcc-10.5.0 cocci
alpha                randconfig-r2110-20261210    gcc-10.5.0 cocci
alpha                randconfig-r2110-20261210    gcc-8.5.0  cocci
alpha                randconfig-r2303-20261211    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261211    gcc-13.5.0 sparse
alpha                randconfig-r2310-20261210    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261210    gcc-16.2.0 sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    gcc-16.2.0
arc                           axs103_defconfig    gcc-16.2.0
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-14
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2000-20261211    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2001-20261211    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2002-20261211    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2003-20261211    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2004-20261211    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2005-20261211    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2006-20261211    clang-19
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2007-20261211    clang-19
arc                   randconfig-2200-20261210    gcc-12.5.0 smatch
arc                   randconfig-2200-20261211    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261211    clang-24   cocci
arc                  randconfig-r2101-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2103-20261210    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261211    gcc-9.5.0  cocci
arc                  randconfig-r2106-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2107-20261210    gcc-11.5.0 cocci
arc                  randconfig-r2108-20261210    gcc-9.5.0  cocci
arc                  randconfig-r2109-20261210    gcc-10.5.0 cocci
arc                  randconfig-r2302-20261211    gcc-13.5.0 sparse
arc                  randconfig-r2303-20261210    gcc-12     sparse
arc                  randconfig-r2309-20261210    gcc-16.2.0 sparse
arc                  randconfig-r2311-20261210    gcc-14     sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    clang-17
arm                          at91_dt_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                                  defconfig    gcc-14
arm                                  defconfig    gcc-16.2.0
arm                            h3600_defconfig    gcc-16.2.0
arm                         keystone_defconfig    gcc-16.2.0
arm                          lpc18xx_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    clang-24
arm                           pxa3xx_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2000-20261211    clang-21
arm                   randconfig-2000-20261211    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2001-20261211    clang-21
arm                   randconfig-2001-20261211    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2002-20261211    clang-21
arm                   randconfig-2002-20261211    clang-24
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2003-20261211    clang-19
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2004-20261211    clang-19
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2005-20261211    clang-19
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2006-20261211    clang-19
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                   randconfig-2200-20261211    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261210    gcc-9.5.0  cocci
arm                  randconfig-r2103-20261211    gcc-15.3.0 cocci
arm                  randconfig-r2106-20261210    clang-20   cocci
arm                  randconfig-r2106-20261211    gcc-15.3.0 cocci
arm                  randconfig-r2108-20261210    gcc-10.5.0 cocci
arm                  randconfig-r2302-20261211    clang-24   sparse
arm                  randconfig-r2304-20261210    clang-19   sparse
arm                          s5pv210_defconfig    gcc-16.2.0
arm                         shmobile_defconfig    clang-24
arm                        spear13xx_defconfig    gcc-16.2.0
arm                         spear3xx_defconfig    gcc-16.2.0
arm                         spear6xx_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm                        versatile_defconfig    gcc-16.2.0
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-14
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2000-20261211    clang-21
arm64                 randconfig-2000-20261211    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2001-20261211    clang-21
arm64                 randconfig-2001-20261211    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2002-20261211    clang-21
arm64                 randconfig-2002-20261211    clang-24
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2003-20261211    gcc-9.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261211    gcc-9.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261211    gcc-9.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261211    gcc-9.5.0
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2100-20261210    gcc-9.5.0  cocci
arm64                randconfig-r2102-20261210    gcc-16.2.0 cocci
arm64                randconfig-r2102-20261210    gcc-8.5.0  cocci
arm64                randconfig-r2103-20261211    clang-24   cocci
arm64                randconfig-r2104-20261210    clang-18   cocci
arm64                randconfig-r2105-20261210    clang-18   cocci
arm64                randconfig-r2105-20261210    gcc-11.5.0 cocci
arm64                randconfig-r2106-20261211    clang-17   cocci
arm64                randconfig-r2108-20261210    clang-22   cocci
arm64                randconfig-r2111-20261210    gcc-12.5.0 cocci
arm64                randconfig-r2111-20261211    gcc-10.5.0 cocci
arm64                randconfig-r2301-20261210    gcc-11.5.0 sparse
arm64                randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64                randconfig-r2311-20261210    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-14
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2000-20261211    gcc-11.5.0
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2001-20261211    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2002-20261211    gcc-9.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2003-20261211    gcc-9.5.0
csky                  randconfig-2200-20261210    gcc-16.2.0 smatch
csky                  randconfig-2200-20261211    gcc-9.5.0  smatch
csky                 randconfig-r2102-20261211    gcc-15.3.0 cocci
csky                 randconfig-r2300-20261211    gcc-16.2.0 sparse
hexagon                           alldefconfig    gcc-16.2.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-14
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2000-20261211    gcc-11.5.0
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261211    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2002-20261211    clang-24
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2003-20261211    clang-24
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon               randconfig-2200-20261210    clang-24   smatch
hexagon               randconfig-2200-20261211    clang-20   smatch
hexagon              randconfig-r2100-20261211    clang-24   cocci
hexagon              randconfig-r2101-20261211    gcc-8.5.0  cocci
hexagon              randconfig-r2102-20261210    clang-18   cocci
hexagon              randconfig-r2102-20261211    clang-24   cocci
hexagon              randconfig-r2104-20261211    clang-24   cocci
hexagon              randconfig-r2107-20261211    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261210    clang-22   cocci
hexagon              randconfig-r2111-20261210    gcc-10.5.0 cocci
hexagon              randconfig-r2306-20261210    gcc-14     sparse
hexagon              randconfig-r2307-20261210    gcc-16.2.0 sparse
hexagon              randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261210    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261211    gcc-14
i386        buildonly-randconfig-1001-20261211    gcc-14
i386        buildonly-randconfig-1002-20261211    gcc-14
i386        buildonly-randconfig-1003-20261211    gcc-14
i386        buildonly-randconfig-1004-20261211    gcc-14
i386        buildonly-randconfig-1005-20261211    gcc-14
i386                                 defconfig    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2000-20261211    clang-22
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2001-20261211    clang-22
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2002-20261211    clang-22
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2003-20261211    clang-22
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2004-20261211    clang-22
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2005-20261211    clang-22
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2006-20261211    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2007-20261211    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2008-20261211    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2009-20261211    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2010-20261211    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2011-20261211    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2012-20261211    gcc-14
i386                  randconfig-2100-20261210    gcc-14     cocci
i386                  randconfig-2100-20261211    clang-22   cocci
i386                  randconfig-2100-20261211    clang-23   cocci
i386                  randconfig-2101-20261210    gcc-14     cocci
i386                  randconfig-2101-20261211    clang-22   cocci
i386                  randconfig-2101-20261211    clang-23   cocci
i386                  randconfig-2102-20261210    gcc-14     cocci
i386                  randconfig-2102-20261211    clang-22   cocci
i386                  randconfig-2102-20261211    clang-23   cocci
i386                  randconfig-2103-20261210    gcc-14     cocci
i386                  randconfig-2103-20261211    clang-22   cocci
i386                  randconfig-2103-20261211    clang-23   cocci
i386                  randconfig-2104-20261210    gcc-14     cocci
i386                  randconfig-2104-20261211    clang-22   cocci
i386                  randconfig-2104-20261211    clang-23   cocci
i386                  randconfig-2105-20261210    gcc-14     cocci
i386                  randconfig-2105-20261211    clang-22   cocci
i386                  randconfig-2105-20261211    clang-23   cocci
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2200-20261211    clang-22   smatch
i386                  randconfig-2200-20261211    clang-23   smatch
i386                  randconfig-2300-20261211    gcc-14     sparse
i386                  randconfig-2301-20261210    gcc-14     sparse
i386                  randconfig-2301-20261211    gcc-14     sparse
i386                  randconfig-2302-20261211    gcc-14     sparse
i386                 randconfig-r2100-20261211    clang-24   cocci
i386                 randconfig-r2101-20261211    clang-17   cocci
i386                 randconfig-r2107-20261211    clang-17   cocci
i386                 randconfig-r2107-20261211    gcc-15.3.0 cocci
i386                 randconfig-r2108-20261210    gcc-9.5.0  cocci
i386                 randconfig-r2108-20261211    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261210    gcc-12.5.0 cocci
i386                 randconfig-r2305-20261211    clang-24   sparse
i386                 randconfig-r2309-20261210    gcc-14     sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2000-20261211    gcc-9.5.0
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261211    gcc-9.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2002-20261211    clang-24
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2003-20261211    clang-24
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261211    clang-21   smatch
loongarch            randconfig-r2100-20261211    clang-24   cocci
loongarch            randconfig-r2101-20261211    clang-24   cocci
loongarch            randconfig-r2102-20261211    gcc-8.5.0  cocci
loongarch            randconfig-r2104-20261211    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261211    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261211    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261210    gcc-9.5.0  cocci
loongarch            randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch            randconfig-r2111-20261210    gcc-8.5.0  cocci
loongarch            randconfig-r2302-20261210    clang-19   sparse
loongarch            randconfig-r2302-20261210    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261210    gcc-11.5.0 sparse
loongarch            randconfig-r2305-20261210    gcc-12     sparse
loongarch            randconfig-r2306-20261211    gcc-16.2.0 sparse
loongarch            randconfig-r2308-20261210    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                           amiga_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5235evb_defconfig    clang-17
m68k                         m5272c3_defconfig    clang-17
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                       m54418evb_defconfig    clang-17
m68k                       m54418evb_defconfig    clang-24
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2000-20261211    gcc-8.5.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261211    gcc-8.5.0
m68k                  randconfig-2200-20261210    gcc-13.5.0 smatch
m68k                  randconfig-2200-20261211    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261210    gcc-10.5.0 cocci
m68k                 randconfig-r2100-20261211    gcc-16.2.0 cocci
m68k                 randconfig-r2105-20261210    gcc-9.5.0  cocci
m68k                 randconfig-r2105-20261211    gcc-15.3.0 cocci
m68k                 randconfig-r2106-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261210    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261211    gcc-15.3.0 cocci
m68k                 randconfig-r2300-20261210    clang-19   sparse
m68k                 randconfig-r2300-20261210    gcc-16.2.0 sparse
m68k                 randconfig-r2301-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    clang-22   sparse
m68k                 randconfig-r2302-20261210    gcc-12     sparse
m68k                 randconfig-r2305-20261211    gcc-16.2.0 sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                        alldefconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2000-20261211    gcc-8.5.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261211    gcc-8.5.0
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze           randconfig-r2102-20261211    clang-17   cocci
microblaze           randconfig-r2104-20261210    gcc-10.5.0 cocci
microblaze           randconfig-r2104-20261211    gcc-15.3.0 cocci
microblaze           randconfig-r2106-20261211    gcc-10.5.0 cocci
microblaze           randconfig-r2109-20261210    clang-20   cocci
microblaze           randconfig-r2109-20261211    clang-17   cocci
microblaze           randconfig-r2110-20261210    gcc-11.5.0 cocci
microblaze           randconfig-r2110-20261211    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261210    gcc-11.5.0 sparse
microblaze           randconfig-r2300-20261210    gcc-12     sparse
microblaze           randconfig-r2301-20261210    gcc-12     sparse
microblaze           randconfig-r2308-20261210    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    clang-20
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    gcc-16.2.0
mips                          db1xxx_defconfig    gcc-16.2.0
mips                   decstation_64_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                  decstation_r4k_defconfig    gcc-16.2.0
mips                           eyeq5_defconfig    clang-20
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                            ip28_defconfig    gcc-16.2.0
mips                            ip30_defconfig    clang-24
mips                            ip32_defconfig    clang-17
mips                            ip32_defconfig    gcc-16.2.0
mips                           malta_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    gcc-16.2.0
mips                 malta_qemu_32r6_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
mips                         omega2p_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                         qi_lb60_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2000-20261211    gcc-15.3.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2001-20261211    gcc-15.3.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2002-20261211    gcc-15.3.0
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                  randconfig-2200-20261211    clang-18   smatch
mips                  randconfig-2200-20261211    clang-24   smatch
mips                 randconfig-r2100-20261211    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261210    gcc-16.2.0 cocci
mips                 randconfig-r2105-20261211    clang-17   cocci
mips                 randconfig-r2105-20261211    clang-24   cocci
mips                 randconfig-r2109-20261210    gcc-11.5.0 cocci
mips                 randconfig-r2110-20261211    gcc-10.5.0 cocci
mips                 randconfig-r2111-20261211    gcc-16.2.0 cocci
mips                 randconfig-r2304-20261210    gcc-15.3.0 sparse
mips                 randconfig-r2306-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2310-20261210    gcc-16.2.0 sparse
mips                 randconfig-r2311-20261210    gcc-14     sparse
mips                 randconfig-r2311-20261211    gcc-16.2.0 sparse
mips                         vocore2_defconfig    clang-20
mips                            xway_defconfig    clang-17
nios2                          3c120_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2000-20261211    gcc-9.5.0
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261211    gcc-9.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2002-20261211    clang-24
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2003-20261211    clang-24
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261211    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261210    gcc-16.2.0 cocci
nios2                randconfig-r2103-20261211    clang-24   cocci
nios2                randconfig-r2104-20261211    clang-24   cocci
nios2                randconfig-r2106-20261210    gcc-9.5.0  cocci
nios2                randconfig-r2107-20261210    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261211    gcc-10.5.0 cocci
nios2                randconfig-r2109-20261211    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261210    clang-20   cocci
nios2                randconfig-r2111-20261211    gcc-15.3.0 cocci
nios2                randconfig-r2303-20261210    gcc-11.5.0 sparse
nios2                randconfig-r2307-20261211    gcc-16.2.0 sparse
openrisc                          alldefconfig    gcc-16.2.0
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2000-20261211    gcc-15.3.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261211    gcc-15.3.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261211    gcc-15.3.0
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc             randconfig-r2100-20261211    gcc-9.5.0  cocci
openrisc             randconfig-r2101-20261211    clang-24   cocci
openrisc             randconfig-r2101-20261211    gcc-15.3.0 cocci
openrisc             randconfig-r2102-20261211    gcc-9.5.0  cocci
openrisc             randconfig-r2103-20261210    gcc-9.5.0  cocci
openrisc             randconfig-r2103-20261211    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261211    clang-24   cocci
openrisc             randconfig-r2107-20261211    gcc-8.5.0  cocci
openrisc             randconfig-r2108-20261210    clang-20   cocci
openrisc             randconfig-r2108-20261210    gcc-12.5.0 cocci
openrisc             randconfig-r2108-20261211    gcc-16.2.0 cocci
openrisc             randconfig-r2302-20261210    gcc-11.5.0 sparse
openrisc             randconfig-r2305-20261210    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261210    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2000-20261211    gcc-9.5.0
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2001-20261211    gcc-9.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2002-20261211    gcc-10.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2003-20261211    gcc-10.5.0
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc                randconfig-2200-20261211    gcc-15.3.0 smatch
parisc               randconfig-r2100-20261211    gcc-15.3.0 cocci
parisc               randconfig-r2101-20261211    gcc-16.2.0 cocci
parisc               randconfig-r2103-20261210    clang-18   cocci
parisc               randconfig-r2103-20261210    gcc-10.5.0 cocci
parisc               randconfig-r2104-20261211    clang-24   cocci
parisc               randconfig-r2105-20261211    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261210    gcc-8.5.0  cocci
parisc               randconfig-r2107-20261211    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2110-20261210    gcc-12.5.0 cocci
parisc               randconfig-r2110-20261211    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261210    clang-19   sparse
parisc               randconfig-r2301-20261210    gcc-16.2.0 sparse
parisc               randconfig-r2304-20261211    gcc-16.2.0 sparse
parisc               randconfig-r2305-20261210    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                     adder875_defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    bluestone_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                        ebony_defconfig    clang-24
powerpc                        ebony_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    clang-24
powerpc                       katmai_defconfig    clang-24
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    motionpro_defconfig    gcc-16.2.0
powerpc                      mpc5200_defconfig    clang-17
powerpc                  mpc8315_rdb_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc866_ads_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    clang-24
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2000-20261211    gcc-16.2.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261211    gcc-16.2.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261211    gcc-16.2.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2003-20261211    gcc-10.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261211    gcc-10.5.0
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc               randconfig-2200-20261210    clang-24   smatch
powerpc               randconfig-2200-20261211    clang-17   smatch
powerpc               randconfig-2200-20261211    clang-24   smatch
powerpc              randconfig-r2101-20261211    clang-24   cocci
powerpc              randconfig-r2102-20261210    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261210    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261210    clang-22   cocci
powerpc              randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261210    clang-22   cocci
powerpc              randconfig-r2108-20261211    gcc-15.3.0 cocci
powerpc              randconfig-r2108-20261211    gcc-16.2.0 cocci
powerpc              randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc              randconfig-r2111-20261210    clang-20   cocci
powerpc              randconfig-r2111-20261211    clang-17   cocci
powerpc              randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc              randconfig-r2307-20261210    gcc-14     sparse
powerpc              randconfig-r2308-20261210    gcc-16.2.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    clang-24
powerpc                      tqm8560_defconfig    clang-24
powerpc                      tqm8560_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    clang-20
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2000-20261211    gcc-16.2.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261211    gcc-16.2.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261211    gcc-16.2.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2003-20261211    gcc-10.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261211    gcc-10.5.0
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64             randconfig-2200-20261211    clang-24   smatch
powerpc64            randconfig-r2101-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2103-20261211    clang-24   cocci
powerpc64            randconfig-r2105-20261211    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc64            randconfig-r2109-20261211    gcc-16.2.0 cocci
powerpc64            randconfig-r2110-20261211    clang-17   cocci
powerpc64            randconfig-r2110-20261211    gcc-16.2.0 cocci
powerpc64            randconfig-r2302-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2303-20261210    gcc-15.3.0 sparse
powerpc64            randconfig-r2307-20261210    gcc-16.2.0 sparse
powerpc64            randconfig-r2309-20261210    gcc-16.2.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_k210_defconfig    clang-24
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2000-20261211    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261211    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261211    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261211    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261211    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261211    clang-24
riscv                 randconfig-2006-20261210    clang-17
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2006-20261211    clang-24
riscv                 randconfig-2007-20261210    clang-17
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2007-20261211    clang-24
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                 randconfig-2200-20261211    gcc-12.5.0 smatch
riscv                randconfig-r2100-20261211    clang-17   cocci
riscv                randconfig-r2101-20261211    clang-24   cocci
riscv                randconfig-r2104-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2104-20261211    clang-17   cocci
riscv                randconfig-r2105-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2106-20261210    gcc-10.5.0 cocci
riscv                randconfig-r2106-20261210    gcc-9.5.0  cocci
riscv                randconfig-r2109-20261210    gcc-12.5.0 cocci
riscv                randconfig-r2300-20261210    clang-22   sparse
riscv                randconfig-r2301-20261211    gcc-13.5.0 sparse
riscv                randconfig-r2305-20261211    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2000-20261211    gcc-14.4.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2001-20261211    gcc-14.4.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2002-20261211    gcc-14.4.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2003-20261211    gcc-14.4.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2004-20261211    gcc-14.4.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2005-20261211    gcc-14.4.0
s390                  randconfig-2006-20261210    clang-17
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2006-20261211    clang-24
s390                  randconfig-2007-20261210    clang-17
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2007-20261211    clang-24
s390                  randconfig-2200-20261210    clang-17   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                  randconfig-2200-20261211    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261210    gcc-11.5.0 cocci
s390                 randconfig-r2102-20261211    clang-24   cocci
s390                 randconfig-r2103-20261211    gcc-16.2.0 cocci
s390                 randconfig-r2107-20261210    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261210    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261210    gcc-15.3.0 sparse
s390                 randconfig-r2304-20261210    gcc-16.2.0 sparse
s390                 randconfig-r2306-20261210    gcc-14     sparse
s390                 randconfig-r2308-20261211    gcc-16.2.0 sparse
s390                 randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    clang-20
sh                 ecovec24-romimage_defconfig    clang-24
sh                         edosk7705_defconfig    gcc-16.2.0
sh                              espt_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                             migor_defconfig    clang-24
sh                             migor_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-17
sh                           r7785rp_defconfig    clang-20
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2000-20261211    gcc-16.2.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2001-20261211    gcc-16.2.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2002-20261211    gcc-16.2.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2003-20261211    gcc-16.2.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2004-20261211    gcc-16.2.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2005-20261211    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-17
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2006-20261211    clang-24
sh                    randconfig-2007-20261210    clang-17
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2007-20261211    clang-24
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                    randconfig-2200-20261211    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2101-20261210    gcc-11.5.0 cocci
sh                   randconfig-r2101-20261210    gcc-9.5.0  cocci
sh                   randconfig-r2103-20261210    gcc-16.2.0 cocci
sh                   randconfig-r2103-20261211    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261210    gcc-9.5.0  cocci
sh                   randconfig-r2300-20261211    gcc-13.5.0 sparse
sh                   randconfig-r2301-20261210    gcc-11.5.0 sparse
sh                   randconfig-r2303-20261211    gcc-13.5.0 sparse
sh                   randconfig-r2304-20261211    clang-24   sparse
sh                   randconfig-r2307-20261210    clang-24   sparse
sh                   randconfig-r2307-20261210    gcc-14     sparse
sh                   randconfig-r2309-20261210    gcc-10.5.0 sparse
sh                   randconfig-r2310-20261210    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261211    gcc-10.5.0 sparse
sh                           rsk7201_defconfig    clang-24
sh                           rsk7264_defconfig    clang-24
sh                           rsk7264_defconfig    gcc-16.2.0
sh                           rsk7269_defconfig    clang-24
sh                       rts7751r2d1_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    clang-24
sh                           sdk7780_defconfig    gcc-16.2.0
sh                            se7721_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                              sh03_defconfig    clang-20
sh                              sh03_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                              shx3_defconfig    clang-24
sh                               ul2_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2000-20261211    clang-24
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261211    clang-24
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2002-20261211    clang-18
sparc                 randconfig-2002-20261211    clang-24
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2003-20261211    clang-18
sparc                 randconfig-2003-20261211    clang-24
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261211    gcc-13.5.0 smatch
sparc                randconfig-r2101-20261210    gcc-10.5.0 cocci
sparc                randconfig-r2101-20261211    gcc-9.5.0  cocci
sparc                randconfig-r2102-20261211    gcc-16.2.0 cocci
sparc                randconfig-r2103-20261211    clang-17   cocci
sparc                randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc                randconfig-r2107-20261211    gcc-10.5.0 cocci
sparc                randconfig-r2110-20261210    gcc-9.5.0  cocci
sparc                randconfig-r2110-20261211    gcc-16.2.0 cocci
sparc                randconfig-r2300-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2303-20261210    clang-22   sparse
sparc                randconfig-r2303-20261211    clang-24   sparse
sparc                randconfig-r2308-20261210    gcc-15.3.0 sparse
sparc                randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc                randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc                randconfig-r2311-20261210    gcc-16.2.0 sparse
sparc                        sparc32_defconfig    gcc-16.2.0
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2000-20261211    clang-24
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261211    clang-24
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2002-20261211    clang-18
sparc64               randconfig-2002-20261211    clang-24
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2003-20261211    clang-18
sparc64               randconfig-2003-20261211    clang-24
sparc64               randconfig-2200-20261210    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64               randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64              randconfig-r2100-20261210    clang-18   cocci
sparc64              randconfig-r2104-20261210    gcc-11.5.0 cocci
sparc64              randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc64              randconfig-r2105-20261210    gcc-10.5.0 cocci
sparc64              randconfig-r2105-20261210    gcc-16.2.0 cocci
sparc64              randconfig-r2105-20261211    clang-24   cocci
sparc64              randconfig-r2108-20261211    clang-17   cocci
sparc64              randconfig-r2110-20261210    clang-22   cocci
sparc64              randconfig-r2300-20261210    gcc-11.5.0 sparse
sparc64              randconfig-r2300-20261211    clang-24   sparse
sparc64              randconfig-r2303-20261210    clang-19   sparse
sparc64              randconfig-r2306-20261210    gcc-15.3.0 sparse
sparc64              randconfig-r2306-20261210    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261210    gcc-10.5.0 sparse
um                                alldefconfig    clang-20
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    clang-24
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2000-20261211    clang-24
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2001-20261211    clang-24
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2002-20261211    clang-18
um                    randconfig-2002-20261211    clang-24
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2003-20261211    clang-18
um                    randconfig-2003-20261211    clang-24
um                    randconfig-2200-20261210    clang-24   smatch
um                    randconfig-2200-20261211    gcc-14     smatch
um                   randconfig-r2101-20261210    gcc-8.5.0  cocci
um                   randconfig-r2102-20261210    gcc-11.5.0 cocci
um                   randconfig-r2102-20261210    gcc-9.5.0  cocci
um                   randconfig-r2102-20261211    clang-24   cocci
um                   randconfig-r2103-20261210    gcc-11.5.0 cocci
um                   randconfig-r2104-20261210    gcc-8.5.0  cocci
um                   randconfig-r2105-20261211    clang-24   cocci
um                   randconfig-r2106-20261210    gcc-12.5.0 cocci
um                   randconfig-r2107-20261210    clang-20   cocci
um                   randconfig-r2107-20261210    gcc-12.5.0 cocci
um                   randconfig-r2109-20261210    gcc-8.5.0  cocci
um                   randconfig-r2111-20261210    gcc-9.5.0  cocci
um                   randconfig-r2111-20261211    gcc-16.2.0 cocci
um                   randconfig-r2301-20261211    clang-24   sparse
um                   randconfig-r2306-20261210    clang-24   sparse
um                   randconfig-r2306-20261210    gcc-16.2.0 sparse
um                   randconfig-r2310-20261210    gcc-14     sparse
um                   randconfig-r2311-20261210    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261211    gcc-14
x86_64      buildonly-randconfig-1001-20261211    gcc-14
x86_64      buildonly-randconfig-1002-20261211    gcc-14
x86_64      buildonly-randconfig-1003-20261211    gcc-14
x86_64      buildonly-randconfig-1004-20261211    gcc-14
x86_64      buildonly-randconfig-1005-20261211    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2000-20261211    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2001-20261211    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2002-20261211    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2003-20261211    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2004-20261211    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2005-20261211    gcc-14
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2006-20261210    clang-23
x86_64                randconfig-2006-20261211    clang-22
x86_64                randconfig-2006-20261211    clang-23
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2007-20261210    clang-23
x86_64                randconfig-2007-20261211    clang-22
x86_64                randconfig-2007-20261211    clang-23
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2008-20261210    clang-23
x86_64                randconfig-2008-20261211    clang-22
x86_64                randconfig-2008-20261211    clang-23
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2009-20261210    clang-23
x86_64                randconfig-2009-20261211    clang-22
x86_64                randconfig-2009-20261211    clang-23
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2010-20261210    clang-23
x86_64                randconfig-2010-20261211    clang-22
x86_64                randconfig-2010-20261211    clang-23
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2011-20261210    clang-23
x86_64                randconfig-2011-20261211    clang-22
x86_64                randconfig-2011-20261211    clang-23
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2100-20261210    clang-23   cocci
x86_64                randconfig-2100-20261211    gcc-14     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2101-20261210    clang-23   cocci
x86_64                randconfig-2101-20261211    gcc-14     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2102-20261210    clang-23   cocci
x86_64                randconfig-2102-20261211    gcc-14     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2103-20261210    clang-23   cocci
x86_64                randconfig-2103-20261211    gcc-14     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2104-20261210    clang-23   cocci
x86_64                randconfig-2104-20261211    gcc-14     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2105-20261210    clang-23   cocci
x86_64                randconfig-2105-20261211    gcc-14     cocci
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2200-20261211    gcc-14     smatch
x86_64                randconfig-2300-20261210    gcc-14     sparse
x86_64                randconfig-2300-20261211    gcc-14     sparse
x86_64                randconfig-2301-20261210    gcc-14     sparse
x86_64                randconfig-2301-20261211    gcc-14     sparse
x86_64                randconfig-2302-20261210    gcc-14     sparse
x86_64                randconfig-2302-20261211    gcc-14     sparse
x86_64               randconfig-r2100-20261210    gcc-8.5.0  cocci
x86_64               randconfig-r2101-20261210    clang-18   cocci
x86_64               randconfig-r2103-20261210    gcc-9.5.0  cocci
x86_64               randconfig-r2103-20261211    clang-24   cocci
x86_64               randconfig-r2104-20261211    gcc-9.5.0  cocci
x86_64               randconfig-r2111-20261210    clang-22   cocci
x86_64               randconfig-r2301-20261211    gcc-16.2.0 sparse
x86_64               randconfig-r2302-20261211    gcc-16.2.0 sparse
x86_64               randconfig-r2304-20261210    gcc-12     sparse
x86_64               randconfig-r2305-20261210    clang-22   sparse
x86_64               randconfig-r2305-20261210    gcc-15.3.0 sparse
x86_64               randconfig-r2307-20261210    gcc-16.2.0 sparse
x86_64               randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   cadence_csp_defconfig    clang-24
xtensa                   cadence_csp_defconfig    gcc-16.2.0
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2000-20261211    gcc-11.5.0
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261211    gcc-11.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2002-20261211    clang-18
xtensa                randconfig-2002-20261211    clang-24
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2003-20261211    clang-18
xtensa                randconfig-2003-20261211    clang-24
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa               randconfig-r2106-20261211    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261210    gcc-10.5.0 cocci
xtensa               randconfig-r2107-20261211    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261210    gcc-11.5.0 cocci
xtensa               randconfig-r2109-20261210    gcc-12.5.0 cocci
xtensa               randconfig-r2109-20261211    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261211    gcc-15.3.0 cocci
xtensa               randconfig-r2306-20261210    gcc-10.5.0 sparse
xtensa               randconfig-r2307-20261210    gcc-15.3.0 sparse
xtensa               randconfig-r2308-20261210    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
