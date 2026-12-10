Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C724606A68E
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4xO38okl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wie2+jcU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FB7340340;
	Thu, 10 Dec 2026 15:39:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q_v7eQg1onVN; Thu, 10 Dec 2026 15:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46AC24051C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917172;
	b=mCARhU23UqXl1BbhVT17GQtmq0VWZBwLp2nWCybQrsqq63YR/RandZAKfyu9Kna/XCrl
	 xB/13EUSAPVp7fuhLX+BZZdGtGvwPzeUUrlcyaTyuJZgVb0nIWj6aEzFhOK6NnFc+8+BX
	 wcH2nfOBGdSY1pnwSpW+wUhhJx15iEHI1Y8dsHpfZ53e1Cy853j8YTSgVt/+h8vxTSMns
	 qQfYUcF1Z7W38AEpSEDJl81kdi/9qltDq0dUBvxHGScmq2cLihmfOf7gxyR7zxgL4EAa/
	 K95qLFzq7hdGMVNCj+h+IpXZjrf3EAdFa8BKneP5qh1XY/zGRYbImOi88rkQJwoFrzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8hOYH9UtRMe5ypG5g8waJDN8aYiRqA4Dqi8HGK4Uff8=;
	b=tU6ONaA+/Ky1PmfCoEEI6+GsOglusbkCBN8NfU7q6n6ixLGKcmcY7it7zZ+ksGphgKON
	 NAHXHtepyQwz5V0XoqWh/TUj76QnA6I9p2nHeWd2ILHbW+7GOlIYb+z/J1S99C5HdPOP/
	 1k0Lyr//E3DnrPgxBK+peiI5f+fczDbRa9bOXWRgimKOU7PdAX8s9E92KdMy6QSILO5lb
	 HqQkSXXAvCTlsj2kiJdELoUxSe89UCG/zroOX0ZVe1W03gzCt29DQb1agjlGX5OeIdEo0
	 X8GrtNiQN957vBs4qxKQW8T0/vsJlCNFRRPhpUcVyarESuIn6ZQKB7oVnEjUzno0gvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796917172;
	bh=8hOYH9UtRMe5ypG5g8waJDN8aYiRqA4Dqi8HGK4Uff8=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=4xO38oklZFCGl8vIyea1tjpvkp3jtKv3ZqAiwkARg9KHGwYpUsQxNMB6qUlwzOU/6
	 MekjLrx56BSGQo9QBG92pwmJ58SlB2STHiQHk+QFI/Yz8K+tNs+/DmVczJGDdihDix
	 DaMGlYYWPSPdAZbO+jz5jsvAypQl7e0D83+Nz/7PylV5lkgNygbIY452QQyl75RBr+
	 35twIiKIdD88kRbbY8a6nYxokeBdrk9wwMCy2gM2BtKrkeu8xK19W/4ea17HPbQLsu
	 x8QNK0LgKQSkgueJHO0g0jIVeqeTw/9PfsobwKwvdc+ygGoP8B2sdM6rGLrc9ZGUyU
	 zsksY2t/CumnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46AC24051C;
	Thu, 10 Dec 2026 15:39:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 08BB7478
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:39:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EE1A8400E4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:39:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r11p4iisp3j0 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:39:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7918F400C4
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Wie2+jcU
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7918F400C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796917169; x=1828453169; h=date:from:to:subject:message-id;
 bh=8hOYH9UtRMe5ypG5g8waJDN8aYiRqA4Dqi8HGK4Uff8=;
 b=Wie2+jcUDmqWvta7avCNG/kgpl42w2PunK3+Ehpg/2QxmZXmmHqJ+ZTg
 EuSXOV08FU595xeoSSDLmtJRURVooWPqPryYUU3+eVhW1/7hNK1pkPdru
 lDCnfs94wq0LQrCK4HfjBU/ETXY4OyAmx/fnmgTMHSJ7W/9IqbR8Jo9N0
 Nvct9MeAkkqIO466NYJi/1wWUYhQm6fJtkm+b2o6KYQzMCbLUCGjYvd1l
 DZ2GXtI9zfsjQYC38AAX01EgihKcdVL0bQUa8lzvDnwh6z+osWhRItjlY
 glOPm3HVDoBvXnRbz4QW3Bu1UuDspRwKgpaGt23f+qc2OBPnXq7w9dP+i A==;
X-CSE-ConnectionGUID: 32H7nicgTbO5eUWiKrs7Fg==
X-CSE-MsgGUID: A0vV5dzgTL2m0wdLh1KZ3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5794724"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5794724"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 07:39:23 -0800
X-CSE-ConnectionGUID: 5uetdcoATvu/R2pB9EqsNg==
X-CSE-MsgGUID: wsxrTIpWRqqAwwJc16nd3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16213438"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by fmviesa010.fm.intel.com with ESMTP; 10 Dec 2026 07:39:22 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xbgEp-000000006UY-3tWV;
 Thu, 10 Dec 2026 15:39:19 +0000
Date: Thu, 10 Dec 2026 23:39:15 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:dev-queue] BUILD SUCCESS
 e26b1fce2c957a4c04876136ca9fda3283a69efc
Message-ID: <20261210233915.9tM9Wbo1-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
branch HEAD: e26b1fce2c957a4c04876136ca9fda3283a69efc  ixgbe: implement Total Port Shutdown for E610

elapsed time: 1548m

configs tested: 341
configs skipped: 20

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261209    clang-24   cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2108-20261209    gcc-10.5.0 cocci
arc                  randconfig-r2111-20261209    gcc-14.4.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          assabet_defconfig    gcc-11.5.0
arm                          at91_dt_defconfig    clang-17
arm                                  defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                            omap1_defconfig    clang-17
arm                             qcom_defconfig    clang-17
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261209    gcc-14.4.0 cocci
arm                  randconfig-r2304-20261209    clang-23   sparse
arm                              rpc_defconfig    clang-17
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2104-20261209    gcc-8.5.0  cocci
arm64                randconfig-r2305-20261209    clang-23   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2107-20261209    gcc-10.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2104-20261209    clang-24   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2302-20261209    clang-23   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                 randconfig-r2301-20261209    clang-23   sparse
i386                 randconfig-r2305-20261209    gcc-14     sparse
loongarch                         alldefconfig    clang-17
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2106-20261209    gcc-16.2.0 cocci
loongarch            randconfig-r2306-20261209    clang-19   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         mvme147_defconfig    gcc-11.5.0
m68k                             q40_defconfig    clang-17
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
microblaze                         allnoconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath79_defconfig    clang-17
mips                            jazz_defconfig    clang-17
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2100-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2302-20261209    gcc-14     sparse
mips                 randconfig-r2307-20261209    clang-19   sparse
mips                           rb532_defconfig    clang-17
nios2                             alldefconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2109-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2111-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2309-20261209    gcc-14     sparse
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2102-20261209    clang-17   cocci
openrisc             randconfig-r2105-20261209    clang-17   cocci
openrisc             randconfig-r2306-20261209    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2110-20261209    gcc-14.4.0 cocci
parisc               randconfig-r2307-20261209    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         icon_defconfig    gcc-11.5.0
powerpc                    lite5200b_defconfig    clang-17
powerpc                  mpc836x_rdk_defconfig    clang-17
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2104-20261209    clang-17   cocci
powerpc              randconfig-r2107-20261209    gcc-16.2.0 cocci
powerpc              randconfig-r2109-20261209    gcc-14.4.0 cocci
powerpc              randconfig-r2311-20261209    gcc-14     sparse
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64            randconfig-r2103-20261209    clang-24   cocci
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                randconfig-r2100-20261209    clang-17   cocci
riscv                randconfig-r2101-20261209    clang-17   cocci
riscv                randconfig-r2300-20261209    gcc-14     sparse
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2105-20261209    clang-24   cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2102-20261209    gcc-8.5.0  cocci
sh                   randconfig-r2111-20261209    gcc-16.2.0 cocci
sh                           sdk7780_defconfig    clang-17
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    clang-17
sh                            se7343_defconfig    gcc-11.5.0
sh                            se7724_defconfig    clang-17
sparc                             alldefconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2106-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2107-20261209    gcc-14.4.0 cocci
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2101-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261209    gcc-16.2.0 cocci
sparc64              randconfig-r2304-20261209    gcc-14     sparse
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2102-20261209    clang-24   cocci
um                   randconfig-r2103-20261209    clang-17   cocci
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64               randconfig-r2110-20261209    gcc-10.5.0 cocci
x86_64               randconfig-r2300-20261209    clang-23   sparse
x86_64               randconfig-r2301-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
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
xtensa                             allnoconfig    clang-24
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2110-20261209    gcc-16.2.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
