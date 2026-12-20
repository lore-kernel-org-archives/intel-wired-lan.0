Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CD6606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 03:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ahXsdT30;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HMwxeb0W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13CBF81280;
	Sun, 20 Dec 2026 03:18:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i-3XvM5Vz0wG; Sun, 20 Dec 2026 03:18:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1ADDD8127E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797736720;
	b=HxEZyvsTZDO+LQZDPRRQX2EBISdZdwbxBgPIdIUbDB3C9xTsIFtkf8u61r6IvNvclm6j
	 CpRiP/A8+OgePBy90UtFkg5VmZ8vtuehW0dS9BPjoSqS0iRrABQa/stbYweTmb3q7kZRn
	 S53sVbPnhVAC2CNxgGjI16oMsZadB8in8yQNMpGwTXzA7CDVbJ5skxzsnjJJ1dgMvBC/u
	 LYm3noAFlQPLf+3vNesbcUuW/R9ySygwhAlg/H4KpbEFmdEJ6POhcnVXv9djQncmXR9bp
	 1VN5zSAeJLJtSBYQ4XZ6ZF6LqpeX+lBsQ15cMbM9KeFRYoxtI+WbK/wP99/6muIJAqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797736720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8s24WQcv5bULiUy/MWMd55hXECoQhPVpVz3+Z+PKBPg=;
	b=IdKCklLkSQxO07+vOIlmWgstyUAVW/K/CCP0z45L+JnkEvE6zwyOgsRDIUCEsrUzQCQr
	 FsDOyvpvpaXLFHNliVf2B4zGPG8Tl3JapE5/YJ1eO6HyPTtSVuXlEOT56bp7vHr6sDVAf
	 8wWtw7ZX3EfsTPma8urnjOnlnH894bV+taf6FPp/c9fHBAJ9aEFJGwqaHSY+nx0EmmC5v
	 iNJm3Y9qQTz6mTdZ6VmQPxgwQUXffs2ik4iPYiJGtb/KmaBM8utmQYeJmiASg23VgXY6k
	 mSUN/K+e+gi4t7jUmyM2pn3h8UPg7EtLvce6Y2oQqxLMgrB0Dqqm2D0JpyjPQ/bhq3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797736720;
	bh=8s24WQcv5bULiUy/MWMd55hXECoQhPVpVz3+Z+PKBPg=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ahXsdT30u3Neo8RDku3SCQzJZOpbu6Mk5H63yuzTRfntvz/zs11MEeB0/yVcqNfHJ
	 lCz2zsMEauL4FLOz6l7aDtT5TUkfYFl1SsbjCiLzISHqqgEumFBbexatsn/GGWXbJn
	 wmxfOmxmNesURxfk+vegpg72XheL74GJjXOTHUSKe/+3CQXOmiZYZUj2emqnyVnhvL
	 jCRm5DMZMFGkDNBuqpdmoVhkh8p2PuG0Dg0xi8O1uViPGVUGXm9IR+5j83hCRh4Ikv
	 IpzugLGkl5l1zL6WpafrsxfbWi63iNEPDlJZHBHnUkNx0DgYJOsnEpuNKQeBH0IIe5
	 MIHwDecRYE02Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1ADDD8127E;
	Sun, 20 Dec 2026 03:18:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A97CF6C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 03:18:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A128460644
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 03:18:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pYcJvcLjKTvW for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 03:18:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AEAED60642
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=HMwxeb0W
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AEAED60642
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 03:18:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797736717; x=1829272717; h=date:from:to:subject:message-id;
 bh=8s24WQcv5bULiUy/MWMd55hXECoQhPVpVz3+Z+PKBPg=;
 b=HMwxeb0WMOuQ+Jv4hUb8oEB2L0QwQTzB/Gi1GNLOEX7gks7r9vsIz4fa
 nBb6CyIVPDXq+2rmlclCthLTiYcWpskW3Njubeed/7MvBVi5+bhwn256O
 yG5oD8600wx8Y63EggUywKbdWfumL6kUWnDuJJph96rLRh88p2890bPuz
 UQ28XVqxCDx5c7F/4S7xBm7uhARZIwm8WJlS/CasU2X04UI2eCLlMu5wk
 qSXVqj7ggwgxXMOW1IfsMesXhB+qqgluW4YohUw4WmycHI2zoTJZ8sGZ6
 4OBxWE8BP6EPie164uvImseFVoPZWrzuwgOE39WB3IllQiC6mrZn3dvGu g==;
X-CSE-ConnectionGUID: E0k9XdvjTZ6scN/Rz/oSvQ==
X-CSE-MsgGUID: JagL3kADRD+7Er61Z5Apow==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6775434"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6775434"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 19:18:35 -0800
X-CSE-ConnectionGUID: rIndsIngSZChPNpZKjYqhA==
X-CSE-MsgGUID: Do0S17wmSgOC5ScfjBLnEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; d="scan'208";a="18265363"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa008.jf.intel.com with ESMTP; 19 Dec 2026 19:18:33 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xf7RP-00000000ULp-1z9n;
 Sun, 20 Dec 2026 03:18:31 +0000
Date: Sun, 20 Dec 2026 11:18:22 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:main] BUILD SUCCESS
 f35ff5412227ea4c0bd0a6f59a5d865ed55a4835
Message-ID: <20261220111822.FhIajhie-lkp@intel.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git main
branch HEAD: f35ff5412227ea4c0bd0a6f59a5d865ed55a4835  mptcp: pm: keep port-specific endpoints from becoming ID 0

elapsed time: 2027m

configs tested: 465
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261219    gcc-15.3.0
alpha        randconfig-2000-20261220    gcc-10.5.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2001-20261220    gcc-10.5.0
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha        randconfig-2200-20261220    gcc-8.5.0  smatch
alpha       randconfig-r2103-20261219    clang-24   cocci
alpha       randconfig-r2105-20261220    gcc-16.2.0 cocci
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261219    gcc-11.5.0
arc          randconfig-2000-20261220    gcc-10.5.0
arc          randconfig-2001-20261219    gcc-8.5.0
arc          randconfig-2001-20261220    gcc-10.5.0
arc          randconfig-2002-20261219    gcc-11.5.0
arc          randconfig-2002-20261220    gcc-10.5.0
arc          randconfig-2003-20261219    gcc-9.5.0
arc          randconfig-2003-20261220    gcc-10.5.0
arc          randconfig-2004-20261219    gcc-11.5.0
arc          randconfig-2004-20261220    gcc-10.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2005-20261220    gcc-10.5.0
arc          randconfig-2006-20261219    gcc-11.5.0
arc          randconfig-2006-20261220    gcc-10.5.0
arc          randconfig-2007-20261219    gcc-9.5.0
arc          randconfig-2007-20261220    gcc-10.5.0
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc          randconfig-2200-20261220    gcc-8.5.0  smatch
arc         randconfig-r2103-20261219    gcc-16.2.0 cocci
arc         randconfig-r2106-20261220    clang-24   cocci
arc         randconfig-r2111-20261219    gcc-14.4.0 cocci
arc         randconfig-r2303-20261219    gcc-8.5.0  sparse
arc         randconfig-r2305-20261219    gcc-8.5.0  sparse
arc         randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm             am200epdkit_defconfig    clang-24
arm                         defconfig    clang-20
arm              footbridge_defconfig    clang-24
arm                multi_v7_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-14
arm          randconfig-2000-20261219    gcc-10.5.0
arm          randconfig-2000-20261220    gcc-11.5.0
arm          randconfig-2001-20261219    clang-22
arm          randconfig-2001-20261220    gcc-11.5.0
arm          randconfig-2002-20261219    gcc-8.5.0
arm          randconfig-2002-20261220    gcc-11.5.0
arm          randconfig-2003-20261219    gcc-11.5.0
arm          randconfig-2003-20261220    gcc-10.5.0
arm          randconfig-2004-20261219    gcc-13.5.0
arm          randconfig-2004-20261220    gcc-10.5.0
arm          randconfig-2005-20261219    clang-24
arm          randconfig-2005-20261220    gcc-10.5.0
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2006-20261220    gcc-10.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm          randconfig-2200-20261220    gcc-16.2.0 smatch
arm         randconfig-r2110-20261219    gcc-11.5.0 cocci
arm                vexpress_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261219    clang-19
arm64        randconfig-2000-20261220    gcc-11.5.0
arm64        randconfig-2001-20261219    clang-21
arm64        randconfig-2001-20261220    gcc-11.5.0
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2002-20261220    gcc-11.5.0
arm64        randconfig-2003-20261219    gcc-8.5.0
arm64        randconfig-2004-20261219    clang-24
arm64        randconfig-2005-20261219    clang-24
arm64        randconfig-2006-20261219    clang-23
arm64        randconfig-2200-20261219    clang-17   smatch
arm64        randconfig-2200-20261220    gcc-9.5.0  smatch
arm64       randconfig-r2101-20261219    gcc-16.2.0 cocci
arm64       randconfig-r2301-20261219    gcc-16.2.0 sparse
arm64       randconfig-r2301-20261219    gcc-8.5.0  sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-11.5.0
csky         randconfig-2000-20261220    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-16.2.0
csky         randconfig-2001-20261220    gcc-16.2.0
csky         randconfig-2002-20261219    gcc-15.3.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky         randconfig-2200-20261220    gcc-10.5.0 smatch
csky        randconfig-r2100-20261219    gcc-16.2.0 cocci
csky        randconfig-r2102-20261219    gcc-16.2.0 cocci
csky        randconfig-r2105-20261219    clang-24   cocci
csky        randconfig-r2305-20261219    gcc-8.5.0  sparse
csky        randconfig-r2311-20261219    clang-24   sparse
hexagon                  alldefconfig    clang-24
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261219    clang-24
hexagon      randconfig-2000-20261220    gcc-16.2.0
hexagon      randconfig-2001-20261219    clang-24
hexagon      randconfig-2001-20261220    gcc-16.2.0
hexagon      randconfig-2002-20261219    clang-24
hexagon      randconfig-2002-20261220    gcc-8.5.0
hexagon      randconfig-2003-20261219    clang-23
hexagon      randconfig-2003-20261220    gcc-8.5.0
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon      randconfig-2200-20261220    clang-24   smatch
hexagon     randconfig-r2104-20261220    gcc-16.2.0 cocci
hexagon     randconfig-r2300-20261219    gcc-8.5.0  sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261219    clang-23
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261219    clang-23
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2004-20261219    clang-23
i386         randconfig-2004-20261219    gcc-14
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261219    gcc-14
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261219    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261219    gcc-12     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261219    clang-23   cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2200-20261220    gcc-14     smatch
i386         randconfig-2300-20261219    clang-23   sparse
i386         randconfig-2300-20261219    gcc-14     sparse
i386         randconfig-2301-20261219    clang-23   sparse
i386         randconfig-2301-20261219    gcc-14     sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386        randconfig-r2102-20261220    gcc-16.2.0 cocci
i386        randconfig-r2110-20261219    gcc-14.4.0 cocci
i386        randconfig-r2306-20261219    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2000-20261220    gcc-8.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261220    gcc-8.5.0
loongarch    randconfig-2002-20261219    clang-24
loongarch    randconfig-2002-20261220    gcc-8.5.0
loongarch    randconfig-2003-20261219    gcc-16.2.0
loongarch    randconfig-2003-20261220    gcc-8.5.0
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch    randconfig-2200-20261220    clang-24   smatch
loongarch   randconfig-r2310-20261219    clang-24   sparse
loongarch   randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                  atari_defconfig    gcc-14
m68k                        defconfig    gcc-16.2.0
m68k               m5235evb_defconfig    gcc-16.2.0
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261219    gcc-14.4.0
m68k         randconfig-2000-20261220    gcc-10.5.0
m68k         randconfig-2001-20261219    gcc-8.5.0
m68k         randconfig-2001-20261220    gcc-10.5.0
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k         randconfig-2200-20261220    gcc-15.3.0 smatch
m68k        randconfig-r2302-20261219    gcc-9.5.0  sparse
m68k                   virt_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261219    gcc-11.5.0
microblaze   randconfig-2000-20261220    gcc-10.5.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261220    gcc-10.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2101-20261220    gcc-16.2.0 cocci
microblaze  randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2109-20261220    clang-24   cocci
microblaze  randconfig-r2308-20261219    clang-24   sparse
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                bcm63xx_defconfig    clang-24
mips         decstation_r4k_defconfig    gcc-14
mips                   ip22_defconfig    gcc-16.2.0
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261219    gcc-13.5.0
mips         randconfig-2001-20261219    clang-24
mips         randconfig-2002-20261219    gcc-9.5.0
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips         randconfig-2200-20261220    clang-24   smatch
mips        randconfig-r2102-20261219    clang-24   cocci
mips        randconfig-r2108-20261219    gcc-14.4.0 cocci
mips        randconfig-r2111-20261219    gcc-14.4.0 cocci
mips           sb1250_swarm_defconfig    gcc-16.2.0
nios2                    alldefconfig    clang-24
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2000-20261220    gcc-8.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2001-20261220    gcc-8.5.0
nios2        randconfig-2002-20261219    gcc-11.5.0
nios2        randconfig-2002-20261220    gcc-8.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2003-20261220    gcc-8.5.0
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2        randconfig-2200-20261220    gcc-11.5.0 smatch
nios2       randconfig-r2104-20261219    gcc-11.5.0 cocci
nios2       randconfig-r2107-20261220    clang-24   cocci
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261219    gcc-16.2.0
openrisc     randconfig-2001-20261219    gcc-16.2.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261220    gcc-10.5.0 smatch
openrisc    randconfig-r2104-20261219    gcc-16.2.0 cocci
openrisc    randconfig-r2304-20261219    gcc-10.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2000-20261220    gcc-8.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2001-20261220    gcc-8.5.0
parisc       randconfig-2002-20261219    gcc-9.5.0
parisc       randconfig-2002-20261220    gcc-15.3.0
parisc       randconfig-2003-20261219    gcc-15.3.0
parisc       randconfig-2003-20261220    gcc-15.3.0
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc       randconfig-2200-20261220    gcc-16.2.0 smatch
parisc      randconfig-r2100-20261219    gcc-8.5.0  cocci
parisc      randconfig-r2100-20261220    gcc-16.2.0 cocci
parisc      randconfig-r2105-20261219    gcc-16.2.0 cocci
parisc      randconfig-r2306-20261219    clang-24   sparse
parisc64                    defconfig    gcc-16.2.0
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-24
powerpc              mgcoge_defconfig    gcc-14
powerpc           motionpro_defconfig    clang-21
powerpc             mpc5200_defconfig    clang-24
powerpc       mpc834x_itxgp_defconfig    gcc-14
powerpc          mpc866_ads_defconfig    clang-24
powerpc               ppc64_defconfig    gcc-14
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2000-20261220    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2001-20261220    clang-24
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2002-20261220    clang-24
powerpc      randconfig-2003-20261219    clang-17
powerpc      randconfig-2003-20261220    gcc-15.3.0
powerpc      randconfig-2004-20261219    gcc-14.4.0
powerpc      randconfig-2004-20261220    gcc-15.3.0
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc      randconfig-2200-20261220    gcc-11.5.0 smatch
powerpc     randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc             tqm8540_defconfig    gcc-16.2.0
powerpc             tqm8560_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2000-20261220    clang-24
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2001-20261220    clang-24
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2002-20261220    clang-24
powerpc64    randconfig-2003-20261219    gcc-14.4.0
powerpc64    randconfig-2003-20261220    gcc-15.3.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2004-20261220    gcc-15.3.0
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64    randconfig-2200-20261220    gcc-10.5.0 smatch
powerpc64   randconfig-r2100-20261219    clang-24   cocci
powerpc64   randconfig-r2101-20261219    gcc-16.2.0 cocci
powerpc64   randconfig-r2107-20261219    clang-24   cocci
powerpc64   randconfig-r2109-20261219    gcc-14.4.0 cocci
powerpc64   randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                    allmodconfig    clang-24
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261219    clang-24
riscv        randconfig-2000-20261220    gcc-8.5.0
riscv        randconfig-2001-20261219    clang-24
riscv        randconfig-2001-20261220    gcc-8.5.0
riscv        randconfig-2002-20261219    gcc-14.4.0
riscv        randconfig-2002-20261220    gcc-8.5.0
riscv        randconfig-2003-20261219    clang-17
riscv        randconfig-2003-20261220    gcc-8.5.0
riscv        randconfig-2004-20261219    clang-24
riscv        randconfig-2004-20261220    gcc-8.5.0
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2005-20261220    gcc-8.5.0
riscv        randconfig-2006-20261219    gcc-8.5.0
riscv        randconfig-2006-20261220    gcc-10.5.0
riscv        randconfig-2007-20261219    clang-23
riscv        randconfig-2007-20261220    gcc-10.5.0
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv        randconfig-2200-20261220    clang-22   smatch
riscv       randconfig-r2106-20261219    clang-19   cocci
riscv       randconfig-r2106-20261219    gcc-14.4.0 cocci
riscv       randconfig-r2107-20261219    gcc-14.4.0 cocci
riscv       randconfig-r2108-20261220    clang-24   cocci
s390                        defconfig    clang-23
s390         randconfig-2000-20261219    gcc-14.4.0
s390         randconfig-2000-20261220    gcc-15.3.0
s390         randconfig-2001-20261219    clang-19
s390         randconfig-2001-20261220    gcc-15.3.0
s390         randconfig-2002-20261219    gcc-14.4.0
s390         randconfig-2002-20261220    gcc-15.3.0
s390         randconfig-2003-20261219    clang-24
s390         randconfig-2003-20261220    gcc-15.3.0
s390         randconfig-2004-20261219    clang-17
s390         randconfig-2004-20261220    gcc-15.3.0
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2005-20261220    gcc-15.3.0
s390         randconfig-2006-20261219    gcc-10.5.0
s390         randconfig-2006-20261220    gcc-10.5.0
s390         randconfig-2007-20261219    gcc-8.5.0
s390         randconfig-2007-20261220    gcc-10.5.0
s390         randconfig-2200-20261219    clang-17   smatch
s390         randconfig-2200-20261220    gcc-8.5.0  smatch
s390        randconfig-r2102-20261219    gcc-14.4.0 cocci
s390        randconfig-r2108-20261219    gcc-14.4.0 cocci
s390        randconfig-r2111-20261220    clang-24   cocci
s390        randconfig-r2307-20261219    clang-24   sparse
s390        randconfig-r2309-20261219    clang-24   sparse
s390               zfcpdump_defconfig    gcc-14
sh                          defconfig    clang-24
sh           randconfig-2000-20261219    gcc-11.5.0
sh           randconfig-2000-20261220    gcc-10.5.0
sh           randconfig-2001-20261219    gcc-9.5.0
sh           randconfig-2001-20261220    gcc-10.5.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2002-20261220    gcc-10.5.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2003-20261220    gcc-10.5.0
sh           randconfig-2004-20261219    gcc-15.3.0
sh           randconfig-2004-20261220    gcc-10.5.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2005-20261220    gcc-10.5.0
sh           randconfig-2006-20261219    gcc-11.5.0
sh           randconfig-2006-20261220    gcc-10.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2007-20261220    gcc-10.5.0
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh           randconfig-2200-20261220    gcc-14.4.0 smatch
sh          randconfig-r2101-20261219    clang-24   cocci
sh                  sdk7786_defconfig    gcc-16.2.0
sh                   se7750_defconfig    clang-24
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261219    gcc-15.3.0
sparc        randconfig-2000-20261220    clang-23
sparc        randconfig-2001-20261219    gcc-8.5.0
sparc        randconfig-2001-20261220    clang-23
sparc        randconfig-2002-20261219    gcc-11.5.0
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261219    gcc-13.5.0
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc        randconfig-2200-20261220    gcc-14.4.0 smatch
sparc       randconfig-r2103-20261220    gcc-16.2.0 cocci
sparc       randconfig-r2303-20261219    gcc-8.5.0  sparse
sparc       randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261219    clang-24
sparc64      randconfig-2000-20261220    clang-23
sparc64      randconfig-2001-20261219    clang-23
sparc64      randconfig-2001-20261220    clang-23
sparc64      randconfig-2002-20261219    clang-20
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261219    gcc-16.2.0
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64      randconfig-2200-20261220    gcc-8.5.0  smatch
sparc64     randconfig-r2103-20261219    clang-24   cocci
sparc64     randconfig-r2109-20261219    clang-24   cocci
sparc64     randconfig-r2110-20261220    clang-24   cocci
sparc64     randconfig-r2111-20261219    gcc-11.5.0 cocci
sparc64     randconfig-r2302-20261219    gcc-8.5.0  sparse
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261219    clang-24
um           randconfig-2000-20261220    clang-23
um           randconfig-2001-20261219    gcc-14
um           randconfig-2001-20261220    clang-23
um           randconfig-2002-20261219    gcc-14
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261219    gcc-14
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261219    gcc-14     smatch
um           randconfig-2200-20261220    clang-24   smatch
um          randconfig-r2104-20261219    clang-24   cocci
um          randconfig-r2105-20261219    clang-24   cocci
um                   x86_64_defconfig    clang-24
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261219    clang-23
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261219    clang-23
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261219    clang-23
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261219    clang-23
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261219    clang-23
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2009-20261219    clang-23
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2100-20261220    clang-23   cocci
x86_64       randconfig-2101-20261219    clang-23   cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261220    clang-23   cocci
x86_64       randconfig-2102-20261219    clang-23   cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261220    clang-23   cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261220    clang-23   cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261220    clang-23   cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261220    clang-23   cocci
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2200-20261220    gcc-14     smatch
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261219    gcc-12     sparse
x86_64       randconfig-2301-20261219    gcc-14     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64      randconfig-r2108-20261219    clang-23   cocci
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa          nommu_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-9.5.0
xtensa       randconfig-2000-20261220    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261220    gcc-16.2.0
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261220    gcc-16.2.0 smatch
xtensa      randconfig-r2300-20261219    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
