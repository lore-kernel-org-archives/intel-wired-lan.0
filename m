Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118B4606A628
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 19:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xFDdhcd5;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fv5fJJXF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE4AC405B6;
	Mon, 21 Dec 2026 19:16:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QyzcOwn1O7DN; Mon, 21 Dec 2026 19:16:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F5B140543
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797880563;
	b=jIzd6b5KT8ahfnI116Ba0kPuQV4eiCZ2aesS3BjGW4iLdnCsfpereiK3f4UM9pR/57CA
	 79YrUtE970XfD3ak/lIqbC0dQvcQtF9nrTmc/b5E4DfEMixYWt0EBP9l9jvgoIrqTTlNP
	 JZpl2gsYVzHWdfw08MQMWs47N1ls+qs+UkHHwuNdo8+B9LWHs/rCjZEdmtYpsLqPraQZ5
	 NF0eRwRNqm7uBePpdb9nFCpRgxZbXNYOa+Zjjlgf1wRf760OSWM8UV4BHJ0LW1jL4+wWj
	 PVThesZSFqLytfi0nbNKoqmSKq0Cp9//HFTdKDQtyonnoIUCxJZ1EWwHFuBMK+XhIWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797880563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=49Q1tYvEBm1OWpZKQAf0bfVPIcR5ymeAlW0qGrWaMbI=;
	b=BTvgtqk3bpLnM06kFRbeMceAO9XQbFOJw2U2/I3omqcGWKQuUFkRatu3j4LogG2dEs5S
	 D3g3V2/nOuWMU4H2ffYQbLBipAICPJEx6vQBx8oZvodl+LQKZ/PlPw1wvg+0/uN9FMKIR
	 fPeKmU9OSWbeOtmctPZQembu94LDLIlgjPJXxIdbKwFmEE8VQ3HMZPGcmls5w5Mwbnr7L
	 myVwA9ZqXgnr6C+34lgAdWtciMNDWpoQCpS0YXd1e09O0hIYkQDE34X+lOnCLj+MCu4t8
	 up6ahJCAvG9MW65p3HoEY787xx5kWdhcC1jaYwQwQEaGaeRPemSOqO59pVxeL+Ip1qg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797880563;
	bh=49Q1tYvEBm1OWpZKQAf0bfVPIcR5ymeAlW0qGrWaMbI=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xFDdhcd5sJyAear901nt5iKru5xduqyrGxXGSxb1cvvAs3Fqt0juCIUt7Q3qMsGU0
	 lwJfljNEffNxpxLRUs9S6tQSvL2mHvgSf10WRZZTwBNYigH+uDdNl02tF2ct1ofATv
	 fhaOhruOMXGbjaxdjhuKFdGgsSU35T49G5W2EGyfD+CrnDv0IvVrq1Qd+LksOG4432
	 ipsFUuRU3CFsgTRzCQcX1Pol9s45IX5Q5V9W3wCe4esRh8wHl1jljQXskoMpsLnYor
	 WRSvQJKzmsKieFga70Rwnh0pEH+xqUa7a/lrgCbUY0DhQQ1eTbokIN4yAg0rRnrBdS
	 aIMayjy7uXhkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F5B140543;
	Mon, 21 Dec 2026 19:16:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DDACF30A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:16:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C369B80D84
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:16:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HLY8Ab27QVgT for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 19:16:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3873080BCE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=fv5fJJXF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3873080BCE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 19:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797880560; x=1829416560; h=date:from:to:subject:message-id;
 bh=49Q1tYvEBm1OWpZKQAf0bfVPIcR5ymeAlW0qGrWaMbI=;
 b=fv5fJJXFOBT3gy23qrRm9hQJmqAspxmskspitMHgLl5LORiY0TP9l+r0
 +A38kt9o+X46bHA/9gmP4wH/lvBJJ6YBJZzWeaSJHbKPM8Kcm5sfwCO5B
 XHVCie6HwkiKm7Ff5iafJ6RHnhHP2Y/lEj9J4gS89SkHxQA92CGiT7E7r
 xAsvxJ4RdINz5Pw4gAgFyvuivAJ+in9h7KJqweBx/3vCe9Cm6cI2MB5zP
 3UnGKdYTIU03QJSRhuLoIpBjwhJ5U+y+7n3v6iK9OfNzOF79PO5xElcp+
 Zi+fhBVBSIPMCjCDdwm9QtmtXwncD43/ekQBoyuOL8+ZeAaP41AXz57fH w==;
X-CSE-ConnectionGUID: SaQff1EFTr+X98Ku4x7/6g==
X-CSE-MsgGUID: Jqp/9Io4TRmbjKmk0K9ipQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6581556"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6581556"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:15:59 -0800
X-CSE-ConnectionGUID: 44plc+9OSwypj5WpN05cIw==
X-CSE-MsgGUID: tmIs/7RiTE2KoLHtlYOIew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18747704"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 11:15:57 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xfirT-000000002id-0sB2;
 Mon, 21 Dec 2026 19:15:55 +0000
Date: Tue, 22 Dec 2026 03:15:12 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:dev-queue] BUILD SUCCESS
 38c446a95cede2ed5f818fabb355cdbfb3b88bc9
Message-ID: <20261222031512.0Xjqjokt-lkp@intel.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git dev-queue
branch HEAD: 38c446a95cede2ed5f818fabb355cdbfb3b88bc9  ice: do not wait for reset when reading VF stats

elapsed time: 4056m

configs tested: 246
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261221    gcc-11.5.0
alpha        randconfig-2001-20261221    gcc-11.5.0
alpha        randconfig-2200-20261221    gcc-11.5.0 smatch
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261221    gcc-8.5.0
arc          randconfig-2001-20261221    gcc-8.5.0
arc          randconfig-2002-20261221    gcc-8.5.0
arc          randconfig-2003-20261221    gcc-8.5.0
arc          randconfig-2004-20261221    gcc-8.5.0
arc          randconfig-2005-20261221    gcc-8.5.0
arc          randconfig-2006-20261221    gcc-8.5.0
arc          randconfig-2007-20261221    gcc-8.5.0
arc          randconfig-2200-20261221    gcc-11.5.0 smatch
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                keystone_defconfig    gcc-16.2.0
arm          randconfig-2000-20261221    clang-24
arm          randconfig-2001-20261221    clang-24
arm          randconfig-2002-20261221    clang-24
arm          randconfig-2003-20261221    gcc-8.5.0
arm          randconfig-2004-20261221    gcc-8.5.0
arm          randconfig-2005-20261221    gcc-8.5.0
arm          randconfig-2006-20261221    gcc-8.5.0
arm          randconfig-2200-20261221    clang-24   smatch
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261221    clang-24
arm64        randconfig-2001-20261221    clang-24
arm64        randconfig-2002-20261221    clang-24
arm64        randconfig-2003-20261219    gcc-8.5.0
arm64        randconfig-2003-20261221    gcc-15.3.0
arm64        randconfig-2004-20261219    clang-24
arm64        randconfig-2004-20261221    gcc-15.3.0
arm64        randconfig-2005-20261219    clang-24
arm64        randconfig-2005-20261221    gcc-15.3.0
arm64        randconfig-2006-20261219    clang-23
arm64        randconfig-2006-20261221    gcc-15.3.0
arm64        randconfig-2200-20261221    gcc-12.5.0 smatch
arm64       randconfig-r2309-20261221    gcc-8.5.0  sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2002-20261219    gcc-15.3.0
csky         randconfig-2002-20261221    gcc-15.3.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2003-20261221    gcc-15.3.0
csky         randconfig-2200-20261221    gcc-11.5.0 smatch
csky        randconfig-r2109-20261221    gcc-8.5.0  cocci
csky        randconfig-r2306-20261221    gcc-8.5.0  sparse
csky        randconfig-r2307-20261221    gcc-8.5.0  sparse
csky        randconfig-r2308-20261221    gcc-8.5.0  sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2002-20261221    gcc-11.5.0
hexagon      randconfig-2003-20261221    gcc-11.5.0
hexagon      randconfig-2200-20261221    clang-24   smatch
hexagon     randconfig-r2104-20261221    clang-23   cocci
hexagon     randconfig-r2310-20261221    gcc-8.5.0  sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261221    gcc-14
i386         randconfig-2001-20261221    gcc-14
i386         randconfig-2002-20261221    gcc-14
i386         randconfig-2003-20261221    gcc-14
i386         randconfig-2004-20261221    gcc-14
i386         randconfig-2005-20261221    gcc-14
i386         randconfig-2006-20261221    gcc-14
i386         randconfig-2007-20261221    gcc-14
i386         randconfig-2008-20261221    gcc-14
i386         randconfig-2009-20261221    gcc-14
i386         randconfig-2010-20261221    gcc-14
i386         randconfig-2011-20261221    gcc-14
i386         randconfig-2012-20261221    gcc-14
i386         randconfig-2100-20261221    gcc-14     cocci
i386         randconfig-2101-20261221    gcc-14     cocci
i386         randconfig-2102-20261221    gcc-14     cocci
i386         randconfig-2103-20261221    gcc-14     cocci
i386         randconfig-2104-20261221    gcc-14     cocci
i386         randconfig-2105-20261221    gcc-14     cocci
i386         randconfig-2200-20261221    clang-23   smatch
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261221    gcc-8.5.0
loongarch    randconfig-2001-20261221    gcc-8.5.0
loongarch    randconfig-2002-20261221    gcc-11.5.0
loongarch    randconfig-2003-20261221    gcc-11.5.0
loongarch    randconfig-2200-20261221    clang-24   smatch
loongarch   randconfig-r2108-20261221    gcc-8.5.0  cocci
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                 apollo_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261221    gcc-11.5.0
m68k         randconfig-2001-20261221    gcc-11.5.0
m68k         randconfig-2200-20261221    gcc-10.5.0 smatch
m68k        randconfig-r2111-20261221    gcc-8.5.0  cocci
m68k        randconfig-r2311-20261221    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261221    gcc-11.5.0
microblaze   randconfig-2001-20261221    gcc-11.5.0
microblaze   randconfig-2200-20261221    gcc-15.3.0 smatch
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261221    gcc-13.5.0
mips         randconfig-2001-20261221    gcc-13.5.0
mips         randconfig-2002-20261221    gcc-13.5.0
mips         randconfig-2200-20261221    gcc-9.5.0  smatch
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261221    gcc-8.5.0
nios2        randconfig-2001-20261221    gcc-8.5.0
nios2        randconfig-2002-20261221    gcc-11.5.0
nios2        randconfig-2003-20261221    gcc-11.5.0
nios2        randconfig-2200-20261221    gcc-8.5.0  smatch
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261221    gcc-13.5.0
openrisc     randconfig-2001-20261221    gcc-13.5.0
openrisc     randconfig-2002-20261221    gcc-13.5.0
openrisc     randconfig-2200-20261221    gcc-15.3.0 smatch
openrisc    randconfig-r2105-20261221    clang-23   cocci
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261221    gcc-8.5.0
parisc       randconfig-2001-20261221    gcc-8.5.0
parisc       randconfig-2002-20261221    clang-24
parisc       randconfig-2003-20261221    clang-24
parisc       randconfig-2200-20261221    gcc-9.5.0  smatch
parisc      randconfig-r2110-20261221    gcc-8.5.0  cocci
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc      randconfig-2003-20261221    clang-24
powerpc      randconfig-2004-20261221    clang-24
powerpc      randconfig-2200-20261221    clang-17   smatch
powerpc64    randconfig-2003-20261221    clang-24
powerpc64    randconfig-2004-20261221    clang-24
powerpc64   randconfig-r2100-20261221    clang-23   cocci
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261221    clang-17
riscv        randconfig-2001-20261221    clang-17
riscv        randconfig-2002-20261221    clang-17
riscv        randconfig-2003-20261221    clang-17
riscv        randconfig-2004-20261221    clang-17
riscv        randconfig-2005-20261221    clang-17
riscv        randconfig-2006-20261221    gcc-16.2.0
riscv        randconfig-2007-20261221    gcc-16.2.0
riscv        randconfig-2200-20261221    gcc-8.5.0  smatch
riscv       randconfig-r2101-20261221    clang-23   cocci
riscv       randconfig-r2103-20261221    clang-23   cocci
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261221    clang-17
s390         randconfig-2001-20261221    clang-17
s390         randconfig-2002-20261221    clang-17
s390         randconfig-2003-20261221    clang-17
s390         randconfig-2004-20261221    clang-17
s390         randconfig-2005-20261221    clang-17
s390         randconfig-2006-20261221    gcc-16.2.0
s390         randconfig-2007-20261221    gcc-16.2.0
s390         randconfig-2200-20261221    clang-17   smatch
s390        randconfig-r2106-20261221    gcc-8.5.0  cocci
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh           randconfig-2000-20261221    gcc-16.2.0
sh           randconfig-2001-20261221    gcc-16.2.0
sh           randconfig-2002-20261221    gcc-16.2.0
sh           randconfig-2003-20261221    gcc-16.2.0
sh           randconfig-2004-20261221    gcc-16.2.0
sh           randconfig-2005-20261221    gcc-16.2.0
sh           randconfig-2006-20261221    gcc-16.2.0
sh           randconfig-2007-20261221    gcc-16.2.0
sh           randconfig-2200-20261221    gcc-16.2.0 smatch
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261221    gcc-14
sparc        randconfig-2001-20261221    gcc-14
sparc        randconfig-2002-20261221    gcc-8.5.0
sparc        randconfig-2003-20261221    gcc-8.5.0
sparc        randconfig-2200-20261221    gcc-11.5.0 smatch
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261221    gcc-14
sparc64      randconfig-2001-20261221    gcc-14
sparc64      randconfig-2002-20261221    gcc-8.5.0
sparc64      randconfig-2003-20261221    gcc-8.5.0
sparc64      randconfig-2200-20261221    clang-21   smatch
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261221    gcc-14
um           randconfig-2001-20261221    gcc-14
um           randconfig-2002-20261221    gcc-8.5.0
um           randconfig-2003-20261221    gcc-8.5.0
um           randconfig-2200-20261221    clang-24   smatch
um          randconfig-r2102-20261221    clang-23   cocci
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2006-20261221    clang-23
x86_64       randconfig-2007-20261221    clang-23
x86_64       randconfig-2008-20261221    clang-23
x86_64       randconfig-2009-20261221    clang-23
x86_64       randconfig-2010-20261221    clang-23
x86_64       randconfig-2011-20261221    clang-23
x86_64       randconfig-2100-20261221    gcc-12     cocci
x86_64       randconfig-2101-20261221    gcc-12     cocci
x86_64       randconfig-2102-20261221    gcc-12     cocci
x86_64       randconfig-2103-20261221    gcc-12     cocci
x86_64       randconfig-2104-20261221    gcc-12     cocci
x86_64       randconfig-2105-20261221    gcc-12     cocci
x86_64       randconfig-2200-20261221    clang-23   smatch
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2002-20261221    gcc-8.5.0
xtensa       randconfig-2003-20261221    gcc-8.5.0
xtensa       randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa      randconfig-r2107-20261221    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
