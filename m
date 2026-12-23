Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADFD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 20:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CSu12ifY;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQeG48be
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EB2240B76;
	Wed, 23 Dec 2026 20:27:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lqy6bzUlPtq7; Wed, 23 Dec 2026 20:27:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8ED8740B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798057642;
	b=A4BEz3xk9NaSeUWi1ME2vhT7WJqWyNdq6GHjTf7kO4nKpyavpGCpKmIE0uadYFyRO6RC
	 35lXic6e8myV9mo/Y3ZbMVdMpu5REbHM6puvScss+4T1levcntz6SzulQbqylczHsrZYM
	 Bt4NosW6PQe+Wh2uEOvX6y9Ar59ao2L/KrDlv/nQrodGSbytUFJ+ZFa7bzoHu/m3YY6X9
	 s3YrKz4mHThTNtP7i//5BmaUT7sEf9SUpY7WgWd1ybx/MDX7K3Eyr9CKZiotiyzXJ4Crr
	 KNB8JEXj0AMm+cTjsGyh4bL/N5gc5Nkt3uF/k79Qzive4mp4l7/d9u94h2U2KY0CMIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798057642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jBUJAJrOLjMSKJ2P1gCnb7n8hPebXuZAycJiV1jQViY=;
	b=di4UUa5+X9snnd7OGcwOiDnqBa9rfdpj54gIuvcYbCvwZrSKypKeD8CPKvqxSgMpJ7gw
	 /SHgd3Vtc6ANNYWSiB4wMR7jqmoTsin3FjkcDiLpS38eMjhP/eS6JRCuB70mYUCK5Aaz5
	 teLKH9qGMWfnQ/eGaFa1zWo8mdul7j0R1ejlbhIDqaPrIuOpuBPi5AACVAY87x8gJli1E
	 TNJdu663AEzLLnFYsRKc4rEkZ1dAvCTzQewGg+y7gClzGRTk8k5zgQ+L/AUQWPIDiAxua
	 wT85P/jV/zKMHd715+NNraO9lgPxhDvdokrDPvNrvVaTpOeS9aRaFuAzQJfHNoWOtLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQeG48be;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798057642;
	bh=jBUJAJrOLjMSKJ2P1gCnb7n8hPebXuZAycJiV1jQViY=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CSu12ifYHBl50pNLvV0ZYdGUfZVtpwnUs2daJrUIMFuwDl1Y0LJiGEVP5pHJZHuxD
	 /i6CVsV48JuhxBJXvZ2LxO2X3TmGUizyQBGeTkvW++OkpFmGW+3WLRckimbEYydJ19
	 Tp+hpIH9Kr8YYObNYB6uS0BWZgWvWwNWM3AlxUyHlnF2sb6NK8MXftzmIhme9Xe2Uc
	 z5TELu/9svCoteU6dRTOaIxpgY0y6hSluraTXXSQ7f+UFQpPIaTElqbsUXfQ3pZ1ou
	 vuhjBeBumGE/wiyNai8l1hzFO1QuUi3xoL53yn2wgOr6TDWkqbGJXt4J5XNmH847Pv
	 7qM5lj5cG7I/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8ED8740B8F;
	Wed, 23 Dec 2026 20:27:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6EC0389
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 20:27:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E472740B8F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 20:27:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3qHr1s3-zd9 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 20:27:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6FF9840B76
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=FQeG48be
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6FF9840B76
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 20:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798057640; x=1829593640; h=date:from:to:subject:message-id;
 bh=jBUJAJrOLjMSKJ2P1gCnb7n8hPebXuZAycJiV1jQViY=;
 b=FQeG48beIL2Fr/d9i/8jgdg5nU8IaWDyE0F+ZbmbJPH0z9y0505uUZg9
 mc5QP7AucXzUkCE0iUjKg8ZcZ7em6+Cdu2rCQ4S1JNDCAFNLpNurhTO6H
 WxUTSBDIGJVc01xa77YIxd6HN4zRDGVHAmUQsJQ3vHms2mTdyr5djDpgV
 wtgrG0ib0kIHxu1YXq80Gnlvg1JVYWnjVg9NSdJwCsfoy4d8WUnKoxyag
 NzCHztOviDDRk/sJ5A2WKytq51pkcRrBKDB+ttGhz01P6DTUHcQIghy+L
 gOBjTMbMKGFtQj07WMzaOAb/RKVT5Jjbgv5ioD901aKjv4GxgFyOb04bB w==;
X-CSE-ConnectionGUID: nbHtEKzzTOecWF4bQicD9A==
X-CSE-MsgGUID: 1wrsdtLZSFutPExp/NutWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="6784309"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="6784309"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 12:27:19 -0800
X-CSE-ConnectionGUID: eY8onhl2SnWaQzSK+mXHeQ==
X-CSE-MsgGUID: bRlphko3Q8a+L+5kcnFlIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16532107"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
 by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 12:27:17 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xgSva-000000006zg-3nzU;
 Wed, 23 Dec 2026 20:27:14 +0000
Date: Thu, 24 Dec 2026 04:26:55 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:100GbE] BUILD SUCCESS
 d9f2789180d50e18e7a07016e31d552df74081eb
Message-ID: <20261224042655.p7px7o4r-lkp@intel.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git 100GbE
branch HEAD: d9f2789180d50e18e7a07016e31d552df74081eb  ice: fix slow signal rise on SDPs

elapsed time: 1485m

configs tested: 385
configs skipped: 10

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261223    gcc-9.5.0
alpha        randconfig-2001-20261223    gcc-9.5.0
alpha        randconfig-2200-20261223    gcc-9.5.0  smatch
alpha       randconfig-r2100-20261223    gcc-12.5.0 cocci
alpha       randconfig-r2300-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2302-20261223    gcc-16.2.0 sparse
alpha       randconfig-r2310-20261223    clang-24   sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261223    gcc-13.5.0
arc          randconfig-2001-20261223    gcc-13.5.0
arc          randconfig-2002-20261223    gcc-13.5.0
arc          randconfig-2003-20261223    gcc-13.5.0
arc          randconfig-2004-20261223    gcc-13.5.0
arc          randconfig-2005-20261223    gcc-13.5.0
arc          randconfig-2006-20261223    gcc-10.5.0
arc          randconfig-2007-20261223    gcc-10.5.0
arc          randconfig-2200-20261223    gcc-13.5.0 smatch
arc         randconfig-r2103-20261223    clang-17   cocci
arc         randconfig-r2110-20261223    gcc-15.3.0 cocci
arc         randconfig-r2301-20261223    clang-24   sparse
arc         randconfig-r2301-20261223    gcc-8.5.0  sparse
arc         randconfig-r2304-20261223    clang-24   sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                  gemini_defconfig    clang-24
arm          randconfig-2000-20261223    clang-23
arm          randconfig-2001-20261223    clang-23
arm          randconfig-2002-20261223    clang-23
arm          randconfig-2003-20261223    gcc-10.5.0
arm          randconfig-2004-20261223    gcc-10.5.0
arm          randconfig-2005-20261223    gcc-10.5.0
arm          randconfig-2006-20261223    gcc-10.5.0
arm          randconfig-2200-20261223    clang-24   smatch
arm         randconfig-r2101-20261223    clang-24   cocci
arm         randconfig-r2107-20261223    gcc-15.3.0 cocci
arm         randconfig-r2108-20261223    gcc-16.2.0 cocci
arm         randconfig-r2111-20261223    gcc-16.2.0 cocci
arm         randconfig-r2308-20261223    clang-20   sparse
arm         randconfig-r2308-20261223    clang-24   sparse
arm         randconfig-r2309-20261223    clang-20   sparse
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261223    clang-23
arm64        randconfig-2001-20261223    clang-23
arm64        randconfig-2002-20261223    clang-23
arm64        randconfig-2003-20261223    gcc-13.5.0
arm64        randconfig-2004-20261223    gcc-13.5.0
arm64        randconfig-2005-20261223    gcc-13.5.0
arm64        randconfig-2006-20261223    gcc-13.5.0
arm64        randconfig-2200-20261223    gcc-10.5.0 smatch
arm64       randconfig-r2100-20261223    clang-17   cocci
arm64       randconfig-r2104-20261223    clang-17   cocci
arm64       randconfig-r2108-20261223    gcc-15.3.0 cocci
arm64       randconfig-r2305-20261223    clang-24   sparse
arm64       randconfig-r2311-20261223    clang-20   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261223    gcc-11.5.0
csky         randconfig-2001-20261223    gcc-11.5.0
csky         randconfig-2002-20261223    gcc-13.5.0
csky         randconfig-2003-20261223    gcc-13.5.0
csky         randconfig-2200-20261223    gcc-13.5.0 smatch
csky        randconfig-r2101-20261223    clang-24   cocci
csky        randconfig-r2300-20261223    gcc-16.2.0 sparse
csky        randconfig-r2302-20261223    clang-24   sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261223    gcc-11.5.0
hexagon      randconfig-2001-20261223    gcc-11.5.0
hexagon      randconfig-2002-20261223    gcc-9.5.0
hexagon      randconfig-2003-20261223    gcc-9.5.0
hexagon      randconfig-2200-20261223    clang-17   smatch
hexagon     randconfig-r2105-20261223    gcc-12.5.0 cocci
hexagon     randconfig-r2304-20261223    gcc-16.2.0 sparse
hexagon     randconfig-r2307-20261223    clang-24   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-1000-20261223    gcc-14
i386         randconfig-1001-20261223    gcc-14
i386         randconfig-1002-20261223    gcc-14
i386         randconfig-1003-20261223    gcc-14
i386         randconfig-2000-20261223    gcc-14
i386         randconfig-2001-20261223    gcc-14
i386         randconfig-2002-20261223    gcc-14
i386         randconfig-2003-20261223    gcc-14
i386         randconfig-2004-20261223    gcc-14
i386         randconfig-2005-20261223    gcc-14
i386         randconfig-2006-20261223    clang-23
i386         randconfig-2007-20261223    clang-23
i386         randconfig-2008-20261223    clang-23
i386         randconfig-2009-20261223    clang-23
i386         randconfig-2010-20261223    clang-23
i386         randconfig-2011-20261223    clang-23
i386         randconfig-2012-20261223    clang-23
i386         randconfig-2100-20261223    clang-23   cocci
i386         randconfig-2101-20261223    clang-23   cocci
i386         randconfig-2102-20261223    clang-23   cocci
i386         randconfig-2103-20261223    clang-23   cocci
i386         randconfig-2104-20261223    clang-23   cocci
i386         randconfig-2105-20261223    clang-23   cocci
i386         randconfig-2200-20261223    gcc-14     smatch
i386         randconfig-2300-20261223    gcc-14     sparse
i386         randconfig-2301-20261223    gcc-14     sparse
i386         randconfig-2302-20261223    gcc-14     sparse
i386        randconfig-r2105-20261223    clang-24   cocci
i386        randconfig-r2108-20261223    gcc-12.5.0 cocci
i386        randconfig-r2111-20261223    gcc-12.5.0 cocci
i386        randconfig-r2301-20261223    gcc-16.2.0 sparse
loongarch                alldefconfig    gcc-16.2.0
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261223    gcc-11.5.0
loongarch    randconfig-2001-20261223    gcc-11.5.0
loongarch    randconfig-2002-20261223    gcc-9.5.0
loongarch    randconfig-2003-20261223    gcc-9.5.0
loongarch    randconfig-2200-20261223    clang-24   smatch
loongarch   randconfig-r2106-20261223    gcc-12.5.0 cocci
loongarch   randconfig-r2109-20261223    gcc-15.3.0 cocci
loongarch   randconfig-r2304-20261223    gcc-16.2.0 sparse
loongarch   randconfig-r2307-20261223    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    clang-24
m68k               m5329evb_defconfig    clang-24
m68k                    q40_defconfig    clang-24
m68k                    q40_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261223    gcc-9.5.0
m68k         randconfig-2001-20261223    gcc-9.5.0
m68k         randconfig-2200-20261223    gcc-16.2.0 smatch
m68k        randconfig-r2110-20261223    gcc-16.2.0 cocci
m68k        randconfig-r2309-20261223    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261223    gcc-9.5.0
microblaze   randconfig-2001-20261223    gcc-9.5.0
microblaze   randconfig-2200-20261223    gcc-8.5.0  smatch
microblaze  randconfig-r2107-20261223    gcc-16.2.0 cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips              bmips_stb_defconfig    gcc-16.2.0
mips             cu1000-neo_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                   ip27_defconfig    clang-24
mips              malta_kvm_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261223    gcc-15.3.0
mips         randconfig-2001-20261223    gcc-15.3.0
mips         randconfig-2002-20261223    gcc-15.3.0
mips         randconfig-2200-20261223    clang-24   smatch
mips        randconfig-r2103-20261223    gcc-12.5.0 cocci
mips        randconfig-r2104-20261223    clang-24   cocci
mips        randconfig-r2301-20261223    gcc-16.2.0 sparse
mips        randconfig-r2310-20261223    clang-20   sparse
mips                  rb532_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261223    gcc-11.5.0
nios2        randconfig-2001-20261223    gcc-11.5.0
nios2        randconfig-2002-20261223    gcc-9.5.0
nios2        randconfig-2003-20261223    gcc-9.5.0
nios2        randconfig-2200-20261223    gcc-9.5.0  smatch
nios2       randconfig-r2101-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2109-20261223    gcc-12.5.0 cocci
nios2       randconfig-r2302-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2303-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2305-20261223    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261223    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261223    gcc-15.3.0
openrisc     randconfig-2001-20261223    gcc-15.3.0
openrisc     randconfig-2002-20261223    gcc-15.3.0
openrisc     randconfig-2200-20261223    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261223    gcc-15.3.0 cocci
openrisc    randconfig-r2302-20261223    gcc-16.2.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261223    gcc-11.5.0
parisc       randconfig-2001-20261223    gcc-11.5.0
parisc       randconfig-2002-20261223    clang-17
parisc       randconfig-2003-20261223    clang-17
parisc       randconfig-2200-20261223    gcc-11.5.0 smatch
parisc      randconfig-r2305-20261223    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc           bluestone_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    clang-24
powerpc                icon_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    clang-24
powerpc         linkstation_defconfig    gcc-16.2.0
powerpc           microwatt_defconfig    gcc-16.2.0
powerpc          mpc866_ads_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    clang-24
powerpc             powernv_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261223    gcc-8.5.0
powerpc      randconfig-2001-20261223    gcc-8.5.0
powerpc      randconfig-2002-20261223    gcc-8.5.0
powerpc      randconfig-2003-20261223    clang-17
powerpc      randconfig-2004-20261223    clang-17
powerpc      randconfig-2200-20261223    gcc-8.5.0  smatch
powerpc     randconfig-r2100-20261223    clang-24   cocci
powerpc     randconfig-r2101-20261223    clang-17   cocci
powerpc     randconfig-r2300-20261223    gcc-8.5.0  sparse
powerpc     randconfig-r2311-20261223    clang-24   sparse
powerpc     randconfig-r2311-20261223    gcc-8.5.0  sparse
powerpc             skiroot_defconfig    gcc-16.2.0
powerpc            socrates_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261223    gcc-8.5.0
powerpc64    randconfig-2001-20261223    gcc-8.5.0
powerpc64    randconfig-2002-20261223    gcc-8.5.0
powerpc64    randconfig-2003-20261223    clang-17
powerpc64    randconfig-2004-20261223    clang-17
powerpc64   randconfig-r2100-20261223    gcc-12.5.0 cocci
powerpc64   randconfig-r2101-20261223    gcc-12.5.0 cocci
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261223    gcc-8.5.0
riscv        randconfig-2001-20261223    gcc-8.5.0
riscv        randconfig-2002-20261223    gcc-8.5.0
riscv        randconfig-2003-20261223    gcc-8.5.0
riscv        randconfig-2004-20261223    gcc-8.5.0
riscv        randconfig-2005-20261223    gcc-8.5.0
riscv        randconfig-2006-20261223    gcc-13.5.0
riscv        randconfig-2007-20261223    gcc-13.5.0
riscv        randconfig-2200-20261223    clang-24   smatch
riscv       randconfig-r2310-20261223    gcc-8.5.0  sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261223    clang-24
s390         randconfig-2001-20261223    clang-24
s390         randconfig-2002-20261223    clang-24
s390         randconfig-2003-20261223    clang-24
s390         randconfig-2004-20261223    clang-24
s390         randconfig-2005-20261223    clang-24
s390         randconfig-2006-20261223    gcc-13.5.0
s390         randconfig-2007-20261223    gcc-13.5.0
s390         randconfig-2200-20261223    clang-23   smatch
s390        randconfig-r2105-20261223    clang-17   cocci
s390        randconfig-r2107-20261223    gcc-12.5.0 cocci
s390        randconfig-r2109-20261223    gcc-16.2.0 cocci
s390        randconfig-r2111-20261223    gcc-15.3.0 cocci
s390        randconfig-r2309-20261223    gcc-8.5.0  sparse
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                       j2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261223    gcc-13.5.0
sh           randconfig-2001-20261223    gcc-13.5.0
sh           randconfig-2002-20261223    gcc-13.5.0
sh           randconfig-2003-20261223    gcc-13.5.0
sh           randconfig-2004-20261223    gcc-13.5.0
sh           randconfig-2005-20261223    gcc-13.5.0
sh           randconfig-2006-20261223    gcc-13.5.0
sh           randconfig-2007-20261223    gcc-13.5.0
sh           randconfig-2200-20261223    gcc-16.2.0 smatch
sh          randconfig-r2104-20261223    clang-24   cocci
sh          randconfig-r2110-20261223    gcc-12.5.0 cocci
sh          randconfig-r2300-20261223    clang-24   sparse
sh          randconfig-r2303-20261223    gcc-16.2.0 sparse
sh          randconfig-r2306-20261223    clang-20   sparse
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7724_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261223    clang-17
sparc        randconfig-2001-20261223    clang-17
sparc        randconfig-2002-20261223    gcc-15.3.0
sparc        randconfig-2003-20261223    gcc-15.3.0
sparc        randconfig-2200-20261223    gcc-16.2.0 smatch
sparc       randconfig-r2102-20261223    clang-24   cocci
sparc       randconfig-r2105-20261223    clang-24   cocci
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261223    clang-17
sparc64      randconfig-2001-20261223    clang-17
sparc64      randconfig-2002-20261223    gcc-15.3.0
sparc64      randconfig-2003-20261223    gcc-15.3.0
sparc64      randconfig-2200-20261223    clang-24   smatch
sparc64     randconfig-r2100-20261223    clang-24   cocci
sparc64     randconfig-r2105-20261223    gcc-12.5.0 cocci
sparc64     randconfig-r2304-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2306-20261223    gcc-8.5.0  sparse
sparc64     randconfig-r2307-20261223    clang-20   sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261223    clang-17
um           randconfig-2001-20261223    clang-17
um           randconfig-2002-20261223    gcc-15.3.0
um           randconfig-2003-20261223    gcc-15.3.0
um           randconfig-2200-20261223    clang-24   smatch
um          randconfig-r2103-20261223    clang-24   cocci
um          randconfig-r2303-20261223    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261223    gcc-14
x86_64       randconfig-1001-20261223    gcc-14
x86_64       randconfig-1002-20261223    gcc-14
x86_64       randconfig-1003-20261223    gcc-14
x86_64       randconfig-2000-20261223    clang-23
x86_64       randconfig-2001-20261223    clang-23
x86_64       randconfig-2002-20261223    clang-23
x86_64       randconfig-2003-20261223    clang-23
x86_64       randconfig-2004-20261223    clang-23
x86_64       randconfig-2005-20261223    clang-23
x86_64       randconfig-2006-20261223    gcc-14
x86_64       randconfig-2007-20261223    gcc-14
x86_64       randconfig-2008-20261223    gcc-14
x86_64       randconfig-2009-20261223    gcc-14
x86_64       randconfig-2010-20261223    gcc-14
x86_64       randconfig-2011-20261223    gcc-14
x86_64       randconfig-2100-20261223    gcc-14     cocci
x86_64       randconfig-2101-20261223    gcc-14     cocci
x86_64       randconfig-2102-20261223    gcc-14     cocci
x86_64       randconfig-2103-20261223    gcc-14     cocci
x86_64       randconfig-2104-20261223    gcc-14     cocci
x86_64       randconfig-2105-20261223    gcc-14     cocci
x86_64       randconfig-2200-20261223    gcc-14     smatch
x86_64       randconfig-2300-20261223    gcc-14     sparse
x86_64       randconfig-2301-20261223    gcc-14     sparse
x86_64       randconfig-2302-20261223    gcc-14     sparse
x86_64      randconfig-r2102-20261223    clang-17   cocci
x86_64      randconfig-r2102-20261223    clang-24   cocci
x86_64      randconfig-r2102-20261223    gcc-12.5.0 cocci
x86_64      randconfig-r2306-20261223    clang-24   sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa        generic_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261223    gcc-11.5.0
xtensa       randconfig-2001-20261223    gcc-11.5.0
xtensa       randconfig-2002-20261223    gcc-15.3.0
xtensa       randconfig-2003-20261223    gcc-15.3.0
xtensa       randconfig-2200-20261223    gcc-15.3.0 smatch
xtensa      randconfig-r2104-20261223    gcc-12.5.0 cocci
xtensa      randconfig-r2106-20261223    gcc-16.2.0 cocci
xtensa      randconfig-r2303-20261223    gcc-16.2.0 sparse
xtensa      randconfig-r2305-20261223    gcc-16.2.0 sparse
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
