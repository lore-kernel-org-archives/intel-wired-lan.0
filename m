Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E59606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 02:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DN8R3tdz;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ETVHYafh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C70B810AF;
	Sun,  6 Dec 2026 02:17:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kw4O8htCqVr8; Sun,  6 Dec 2026 02:17:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C632F810AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796523421;
	b=ezEqrcwH0l3sKUgJsDfdImZINmxvlH5lTKE8NDLC4W9Ge/6FRz0TZWZOnyHtVnSVzhkI
	 70+ppKUgh7+8uIohdubMRipxbvqxA12L7wr/FSzfLji+kJfn27DI37KNOwx8o8uYGyI89
	 a+EzwJHTmdbGVVIrCkTxVYkoKeiTb6ejyBaVKG8zIPCtvBtp+6UDhlpiEui2/gNMrriVz
	 rPf1EW8rDZqfYnb8JLAxNNcWiAjlXPOWFoaObemGuI12it4edKJyR8sEcssXZLpybiFn/
	 IMtt+Nhi+mqRui9hLG6txLDc7yqdMUJ/5nm57E69v+iM4XvwuHeYP010Gfgq9Wo4R1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796523421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KSK0DUyVDl2PmE/YfcIwemS1TmKqCy8iPXbJI5ZRkMg=;
	b=ne6sS1yYdkzO0d+Sjv2UlMNBiR7TYpfbzVHoGJlRXqr4efu8jLS3SiQhTkbm7d7WfWoa
	 C/U/AFrMvTlv8XxthjBTsuGSozZnl2FxEo8bH2hRQ6OHwVfWpZq/c/v8LP5u/y3mXAnD+
	 UbBrFjjEv1PuzJrWQEvFf79PdaAF6I31XqMbvlUMRaxiuNFg6Es5mARAqDWdwEJ0RVSoa
	 0URkRn8r/hkkiAaFCKosziZ9CjaDviYriMdVVDUliycr96z04dilXomMBnhBiKYSnlWuR
	 6qYMUhXFe/P/KU0Buu2LUNK1wjod72EbKMpU41bbn9988zAibkdX6f3if3Mgv13x7Gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796523421;
	bh=KSK0DUyVDl2PmE/YfcIwemS1TmKqCy8iPXbJI5ZRkMg=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DN8R3tdzRVJXlLh2y84rXIE3QePjDuZvcj7MsQeItSA2gK64697gRTeRCxYOcf5AN
	 2XUYQuIOc+MeD4SfefrBmLMX/HysoRw671oDiL6fBPiUgBmFEGXOonKBH2XpgoQlR3
	 NxdQzXcvcF2fjHBW6Oy90ckFh2eTuX/tLzCM9eUr/Zd+LdsRamT04KVPqa6VW49UvA
	 KusA+DUfitlZWgQfFZ9QtGuTM+Vx+65jtU+hb7R2vPDr9Fp/gQMp5AdsIJENRIV3IJ
	 PcSLKUcTOhoMxeD5oBhdyP48voy/N2wdF+g6W8lLHDKiNlI1g/76Q1Dt7HD5kL5MtT
	 ZQs3u/bukkPYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C632F810AC;
	Sun,  6 Dec 2026 02:17:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6349195F
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 02:17:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4722260629
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 02:17:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ff5FtYJrbaWt for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 02:16:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABB5A60627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ETVHYafh
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ABB5A60627
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 02:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796523419; x=1828059419; h=date:from:to:subject:message-id;
 bh=KSK0DUyVDl2PmE/YfcIwemS1TmKqCy8iPXbJI5ZRkMg=;
 b=ETVHYafhPaCa+ETLhIfwYqW3i302+3O1MeX2N9jbDZvGTQPA1lxArlHP
 IsVaLI4EDbg6zFsJr1PCMHQUGgcucqvGWy40niksy94A8YHvbJKd6KDtY
 X2NB2QgZPvGjCUIP2OW1IQfZhoK25UTctRAmTqZd9Qb5B0hU+uWLjYB2d
 zIgtoR6Ox7wrdcZNnsknpxp7vc5cGhM009TfY2sLKparoYehNOFNJAM1p
 s9WrN3JvRfKm7TEhBipT1TO30IDKUXrWfP//hL4fKvIulj+TFHDi02bqm
 jnMc0O1fqOgVLEG51L8hRBVNs6xrHK+GEEabtoqCZyvDcgzQXfEF4Ozd+ A==;
X-CSE-ConnectionGUID: DagZD9stRXCXtM6cYrzRXg==
X-CSE-MsgGUID: 9Ds/4dSJS1uG27BKJyscew==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5319343"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5319343"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 18:16:57 -0800
X-CSE-ConnectionGUID: MoQn56QSRoiNpF62UM2kCQ==
X-CSE-MsgGUID: Vq6ZFBgnQ9StY93wuqBgZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14423071"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa005.fm.intel.com with ESMTP; 05 Dec 2026 18:16:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xa1o5-00000001nJR-2Ce6;
 Sun, 06 Dec 2026 02:16:53 +0000
Date: Sun, 06 Dec 2026 10:16:31 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:dev-queue] BUILD SUCCESS
 9a9981bd88c8e17dd3533112aea2c9adfdf65188
Message-ID: <20261206101631.ajoopiJ6-lkp@intel.com>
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git dev-queue
branch HEAD: 9a9981bd88c8e17dd3533112aea2c9adfdf65188  idpf: add flow-based XDP fallback for FWs without Tx FIFO support

elapsed time: 1183m

configs tested: 265
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-14.4.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2110-20261205    gcc-9.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-8.5.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-12.5.0
arc                   randconfig-2004-20261205    gcc-10.5.0
arc                   randconfig-2005-20261205    gcc-12.5.0
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      davinci_all_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261205    gcc-12.5.0
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    gcc-8.5.0
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261205    clang-24
arm64                 randconfig-2001-20261205    gcc-8.5.0
arm64                 randconfig-2002-20261205    clang-24
arm64                randconfig-r2309-20261205    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261205    gcc-16.2.0
csky                  randconfig-2001-20261205    gcc-16.2.0
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261205    gcc-16.2.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261205    clang-24
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    clang-22
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    clang-22   cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    clang-22   cocci
i386                  randconfig-2103-20261205    clang-22   cocci
i386                  randconfig-2104-20261205    clang-22   cocci
i386                  randconfig-2105-20261205    clang-22   cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                 randconfig-r2106-20261205    gcc-14     cocci
i386                 randconfig-r2108-20261205    gcc-14     cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2308-20261205    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261205    gcc-15.3.0
m68k                  randconfig-2001-20261205    gcc-9.5.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2102-20261205    gcc-10.5.0 cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-14.4.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261205    clang-24
mips                  randconfig-2001-20261205    clang-20
mips                  randconfig-2002-20261205    gcc-12.5.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2105-20261205    gcc-11.5.0 cocci
mips                 randconfig-r2107-20261205    gcc-15.3.0 cocci
mips                 randconfig-r2310-20261205    gcc-16.2.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-14.4.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2111-20261205    gcc-16.2.0 cocci
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261206    gcc-8.5.0
parisc                randconfig-1001-20261206    gcc-8.5.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2104-20261205    gcc-15.3.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ppa8548_defconfig    clang-24
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-2000-20261205    gcc-15.3.0
powerpc               randconfig-2001-20261205    gcc-8.5.0
powerpc               randconfig-2002-20261205    clang-20
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    clang-24
powerpc64             randconfig-2002-20261205    gcc-13.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    clang-22
riscv                 randconfig-2002-20261205    clang-17
riscv                 randconfig-2003-20261205    gcc-9.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-13.5.0
riscv                randconfig-r2103-20261205    gcc-15.3.0 cocci
riscv                randconfig-r2109-20261205    gcc-8.5.0  cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261205    gcc-15.3.0
s390                  randconfig-2001-20261205    gcc-13.5.0
s390                  randconfig-2002-20261205    gcc-15.3.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-15.3.0
s390                  randconfig-2005-20261205    gcc-8.5.0
s390                 randconfig-r2311-20261205    gcc-8.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-16.2.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-12.5.0
sh                    randconfig-2004-20261205    gcc-16.2.0
sh                    randconfig-2005-20261205    gcc-16.2.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2306-20261205    gcc-16.2.0 sparse
sh                            se7750_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261205    gcc-8.5.0
sparc                 randconfig-2001-20261205    gcc-16.2.0
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261205    clang-24
sparc64               randconfig-2001-20261205    gcc-13.5.0
sparc64               randconfig-2200-20261205    clang-20   smatch
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261205    clang-24
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    gcc-14     cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261205    gcc-16.2.0
xtensa                randconfig-2001-20261205    gcc-14.4.0
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2101-20261205    gcc-11.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
