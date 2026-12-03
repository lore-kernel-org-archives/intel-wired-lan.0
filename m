Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073E6606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 16:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ieiIr8vN;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jCEn7hR9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D343D61B47;
	Thu,  3 Dec 2026 16:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oAYeJTjfpJ9G; Thu,  3 Dec 2026 16:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 763D261B3E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796313937;
	b=VJ7CgSHox399g7dvFzzxbPp3JkBj9/mqEHU5UmFB46XjVjD4F3byOGLzsYvlSE37pi9i
	 e2YnENRMBplq018Le8UPZ1qWaKZmKCIY2LuWMQ6vWWhivjbuZmqpUfImkcZUVYV8KQwbT
	 jdH2/j6AA8+h7t3NQUbN3/GE0ye4Z9mIikt3bF4WpOjryn2JLoJu/Sh2fKKcG9zMpDfZk
	 4OQu/b361ALSAXRg1hjySzcEZkta4kPwMWqkflMENkjV9ndvS4J7SoQcj9FSJKK/DE3b9
	 LLAFQV8epwQZ30urQEZq4SbCOQeMwymBJOaWZeLACNRFpzs0MKWpwLiLlLY4MWWjs2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796313937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BeFUkBc44qv0jmQ0BH5+TpOcWsN53WGRtqQ5rixOFSQ=;
	b=FKTw3SC9Cw6OP8ZuWzjNK2/6xDejH56H+SLCTEa5rpoPwIjD2S6m4+H7QQQOTwNPR9lk
	 f/zFNDnyojSn/YRwYOX1+Lvm4LZZot4B3pQ1lP3VGhcFviZ+2oCVUzP3h5/+fA4dc7+8I
	 uCPYUiy2XAQAWjJoEYNaxCS9fODPeJmS95voYzEPHhGk0P6YjzkzecJOZZosl8NhtN/E9
	 RzYSSkcQd3EGEFFcDNOfxBxHmarB2uDUPxhjPZibc6DoRCGnnze5w6w81OiUvKlKqkgmv
	 PQa+wzkfrM8OPhN6bbRqZ5MUdfslTMmdiJYwdv6UYO3V0EouWaK3c/dT9J8//uo5/OQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796313937;
	bh=BeFUkBc44qv0jmQ0BH5+TpOcWsN53WGRtqQ5rixOFSQ=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ieiIr8vNVsP/qbOfKwEszmnU50kPVwIJar94db1TotbaP+zZRyjD6YzO9TnsNegiw
	 TSIEw5AyDp6CjXdS4sLJrjzZMhXB/z72mIOQkGxa4PFBbspcujL0QFBuXb+86uCDMW
	 BzVbnknUMFuBSW/blA6WyqFuR5XK+422j9xl5yTRYqu+JeIRPn8KBfhn6auXG+PLeQ
	 C5yD5o5OvowKXhReupJTOWmP4Ykm2BD7SAQ/BENKFyrEtMfzCK01bwff38DABHB2We
	 wZyewDL32eYbGPnlCha7x2snaoBpR/5n00YbxnRK/4KTnigj+cZ/D13+uN2F9O5pIR
	 0M/3p9Qj+salg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 763D261B3E;
	Thu,  3 Dec 2026 16:05:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DEAD109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:05:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F7A786579
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b_y-qi3GS8kx for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 16:05:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3880F864DA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=jCEn7hR9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3880F864DA
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 16:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796313935; x=1827849935; h=date:from:to:subject:message-id;
 bh=BeFUkBc44qv0jmQ0BH5+TpOcWsN53WGRtqQ5rixOFSQ=;
 b=jCEn7hR99rarLLR7GQZkYBIKw25fPKZLE3qpd062vVh0qyIgYT9zJYhY
 z3l+ON0ovGFpAISQ8MpxvDZNEmKaVnGVF/TQEcdRGK516frwYt+8RRKGO
 F6DgSfLtHp7p5z+Zf3cdP9R0EjIyQwK9f6teDUFSjIkxLyYePhyJsFYvR
 nc5M7gnU8tgflW4MJtLBzguxCcB5qkPY5X+zckm9ynwSmBJt4pjCM8d6I
 17GtGcdZ99jGq1eRmTnObpGGRDyfKBije6EynUrhqqHHIKkgmMRUmCPwJ
 ZzQ4iNqYXr7XCh1Hp9uR7Iu4tDa77LlmZ9lZBvTIOhFBBs9QXTPY+cNqh g==;
X-CSE-ConnectionGUID: s9BRYmo7TImiTrevqbQXcA==
X-CSE-MsgGUID: 2qqDzbh6TiGn+TYumzIvKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5274658"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5274658"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:05:33 -0800
X-CSE-ConnectionGUID: 2ikL23JBSVyVcBusVeF+fQ==
X-CSE-MsgGUID: BDyKJYJKQra0zB1udB5K7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5327107"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 08:05:32 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZ9JJ-00000001i71-1goD;
 Thu, 03 Dec 2026 16:05:29 +0000
Date: Fri, 04 Dec 2026 00:04:38 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:main] BUILD SUCCESS
 c63b67b946fcd4efb24439f70ee081dfa485dc40
Message-ID: <20261204000438.vW7Y0q3G-lkp@intel.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git main
branch HEAD: c63b67b946fcd4efb24439f70ee081dfa485dc40  tools: ynl: reject missing regen path argument

elapsed time: 918m

configs tested: 390
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261203    gcc-8.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2102-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2105-20261203    gcc-14.4.0 cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2111-20261203    gcc-9.5.0  cocci
arm                  randconfig-r2310-20261203    gcc-14     sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2304-20261203    gcc-14.4.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2104-20261203    gcc-14.4.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2104-20261203    gcc-8.5.0  cocci
hexagon              randconfig-r2107-20261203    gcc-14     cocci
hexagon              randconfig-r2108-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2110-20261203    gcc-9.5.0  cocci
hexagon              randconfig-r2300-20261203    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2102-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2108-20261203    gcc-9.5.0  cocci
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2107-20261203    gcc-8.5.0  cocci
m68k                 randconfig-r2302-20261203    gcc-14.4.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2108-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2306-20261203    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261203    clang-22   cocci
mips                 randconfig-r2108-20261203    gcc-14     cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2306-20261203    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2106-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2107-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2110-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2308-20261203    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261203    gcc-9.5.0  cocci
openrisc             randconfig-r2110-20261203    gcc-14     cocci
openrisc             randconfig-r2306-20261203    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc               randconfig-r2307-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2307-20261203    gcc-14     sparse
parisc               randconfig-r2308-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261203    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    clang-22   cocci
powerpc              randconfig-r2106-20261203    gcc-9.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-13.5.0 cocci
powerpc              randconfig-r2301-20261203    gcc-9.5.0  sparse
powerpc              randconfig-r2305-20261203    gcc-14.4.0 sparse
powerpc              randconfig-r2310-20261203    gcc-10.5.0 sparse
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261203    clang-22   cocci
powerpc64            randconfig-r2111-20261203    gcc-14     cocci
powerpc64            randconfig-r2111-20261203    gcc-9.5.0  cocci
powerpc64            randconfig-r2309-20261203    gcc-10.5.0 sparse
powerpc64            randconfig-r2311-20261203    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2106-20261203    gcc-14     cocci
s390                 randconfig-r2108-20261203    gcc-13.5.0 cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2109-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261203    gcc-13.5.0 cocci
sh                   randconfig-r2306-20261203    gcc-14.4.0 sparse
sh                   randconfig-r2310-20261203    gcc-14.4.0 sparse
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2105-20261203    clang-22   cocci
sparc                randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc                randconfig-r2111-20261203    gcc-13.5.0 cocci
sparc                randconfig-r2300-20261203    gcc-14.4.0 sparse
sparc                randconfig-r2308-20261203    gcc-14.4.0 sparse
sparc                randconfig-r2310-20261203    gcc-14     sparse
sparc                randconfig-r2311-20261203    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2101-20261203    gcc-14.4.0 cocci
sparc64              randconfig-r2101-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2106-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2305-20261203    gcc-9.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2105-20261203    gcc-8.5.0  cocci
um                   randconfig-r2109-20261203    gcc-14     cocci
um                   randconfig-r2109-20261203    gcc-9.5.0  cocci
um                   randconfig-r2303-20261203    gcc-9.5.0  sparse
um                   randconfig-r2308-20261203    gcc-14     sparse
um                   randconfig-r2309-20261203    gcc-14.4.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2103-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2111-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2307-20261203    gcc-14     sparse
x86_64               randconfig-r2311-20261203    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2303-20261203    gcc-14.4.0 sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2307-20261203    gcc-14.4.0 sparse
xtensa               randconfig-r2309-20261203    gcc-14     sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
