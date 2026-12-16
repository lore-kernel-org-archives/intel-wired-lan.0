Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F3606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 01:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ufzOTmKs;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iKUIthgB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1971360A4D;
	Wed, 16 Dec 2026 01:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nydI5GFn7LCZ; Wed, 16 Dec 2026 01:03:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B9E5C608B7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797383008;
	b=j9YYfPPh4E9GW8N8DKbOJFCn0x7atA+vJmqgxdXxBYb8l07WsKmy64YEn1tLUNM+cFHg
	 jZ9J/mkELBk7wxbon8QbGNUCNcMCibA1ZyMwrOfV8da0evx6U+hP/qnaqI4eScbv6CYm9
	 HxB/21EVKLBVS5cmW7K9srE9dwETzXTfPpEfEgf8dbgvt9VI97QtjNpVvSI1pX/nvTX4t
	 oz7TL5M1LO55CEuCpHAxjguEJJQhVCKKuuxwgCL++B856QMweBTqwCd0yNKSnUR5yqC7L
	 XlW/uc+mEi8A9YEOvI6wWPpmLqTxDbQcqsRwhHMOkqtol9eGiGC71x6DNRgbn/8PpGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797383008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=EjOQYx8276R1DD5WssNtaIJ/xyens3FulIl7OVK9wX0=;
	b=cR42V8/Oxob5/CxYQRECdp4HX3ousZYHfL93RK2sEZ+OXLm0v2n/Ud1hNO4w1SnSPy02
	 vuEZO8+o8tf8yuLaOn4W00hUlT9GaxAK+M6PjyXmBEowqxCloq6EemtTwT5i5WWa43ZVl
	 39vq02Ebn373HlYToAIi4A+sYCM0940xhapJ+gzVvk44eRkykOAw79G1kJV/ZyTAXLFZ+
	 pkndbfF96KPOSWQ5ZtVZYxUfKJoZMJmW/hcY8ea5E4ZuLbBG9Yo5zhEfpabXiFA7bKwdx
	 dz3fRE7O0OHym/L7fPMA/GVBd23IkzRsaR2qXHd8bjeRvVjkGkaA4HHITUbB9EzRRFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797383008;
	bh=EjOQYx8276R1DD5WssNtaIJ/xyens3FulIl7OVK9wX0=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ufzOTmKsULzIRrKYYX8uquW7TVAHJaGapPzoxVHurK4nLLLZ5xFAcNicplmDXu3bP
	 k+iwm5nJsmv9VN8/12gAZkM73GX5EQ4lLHk0xGLL5x/jhoPJLBIZ8qREiT0cRE5I5U
	 42IDAi/dR+kvzkyrq2MIBs53SxYB/8TAW/gORQapQplEiQ6kV+1xnzNI4k0/2SwEZn
	 7sC8hdG9+azpKuMcxex5dYJcZOONAx5Zg3Wehd8ol9wJVaef2yNb6VCXR8v0e6oM7g
	 Rqe/dv/NSAe27KkChz6rDjcgGHTRIa/oKlwqfVSUCVKPnaI2OmNcMNqs9pCYbNJis6
	 DAaLSg53dwOgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9E5C608B7;
	Wed, 16 Dec 2026 01:03:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 47BE2F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:03:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2CD1440662
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jY4sw1valBrw for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 01:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E640340658
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=192.198.163.6
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=iKUIthgB
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E640340658
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797383006; x=1828919006; h=date:from:to:subject:message-id;
 bh=Vn+tb4Gwh37uei//hECMOL5Rsw5ZSSiFpDKJbUqcbqY=;
 b=iKUIthgBzK94c6Dh/alVwDYEHJHXe/H3ZJ839XdlXafTRVSCdK80y5dp
 Fg3HAKK3I/jIQOWMuOpRCv2uXLo6TnXhRo0mEzaJE+Axj7ZDsvmfx60P0
 +nD7aCYdEevONVsg0u9Qk46oh3H/vS9m8EZ46ekiG45MP2iex44cOC9lK
 Sc4kjaJZAXTns0+4ZqAsYxSCXPCFhok89+jHhiX0UV+XtMfc8KVRl7pyh
 KXhf5llywx37rexZGCpigIf3lhlsHs35bnkdNY0ehjzTJJ2hWyyzqVYZ3
 ImR5xxdH4fa6oPBXSFqNyHGqALLLle5X9ru8XJQFru045qTBy8SDGibgJ A==;
X-CSE-ConnectionGUID: JRgwjjN4RAiUiZiBmwa6zg==
X-CSE-MsgGUID: XJA0edIiTs+mYmAB4eeY4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="146396"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="146396"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 17:03:24 -0800
X-CSE-ConnectionGUID: bj0mmFaoTPW8dzpexHpipA==
X-CSE-MsgGUID: Wx2vz3VXTg6UHo6s1/Q9LQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17014529"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa008.jf.intel.com with ESMTP; 15 Dec 2026 17:03:22 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xddQN-00000000K79-3wX0;
 Wed, 16 Dec 2026 01:03:19 +0000
Date: Wed, 16 Dec 2026 09:03:05 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:1GbE] BUILD SUCCESS
 548a0565220f0d095aa203f03f0c84dd33f5cebc
Message-ID: <20261216090305.UIsi2B2L-lkp@intel.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git 1GbE
branch HEAD: 548a0565220f0d095aa203f03f0c84dd33f5cebc  xsk: Annotate the lockless accesses of cached_need_wakeup

elapsed time: 1617m

configs tested: 810
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261214    gcc-13.5.0
alpha          randconfig-2000-20261215    gcc-13.5.0
alpha          randconfig-2001-20261214    gcc-13.5.0
alpha          randconfig-2001-20261215    gcc-13.5.0
alpha          randconfig-2200-20261214    gcc-12.5.0 smatch
alpha          randconfig-2200-20261215    gcc-13.5.0 smatch
alpha         randconfig-r2100-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2101-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2103-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2105-20261215    gcc-9.5.0  cocci
alpha         randconfig-r2106-20261215    gcc-13.5.0 cocci
alpha         randconfig-r2108-20261215    gcc-8.5.0  cocci
alpha         randconfig-r2109-20261215    gcc-14     cocci
alpha         randconfig-r2110-20261214    gcc-11.5.0 cocci
alpha         randconfig-r2300-20261215    clang-23   sparse
alpha         randconfig-r2301-20261215    clang-21   sparse
alpha         randconfig-r2306-20261214    gcc-11.5.0 sparse
alpha         randconfig-r2307-20261214    gcc-8.5.0  sparse
alpha         randconfig-r2307-20261215    gcc-11.5.0 sparse
alpha         randconfig-r2307-20261215    gcc-16.2.0 sparse
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                   haps_hs_defconfig    gcc-16.2.0
arc                      hsdk_defconfig    gcc-16.2.0
arc                  nsim_700_defconfig    gcc-16.2.0
arc            randconfig-2000-20261214    gcc-8.5.0
arc            randconfig-2000-20261215    gcc-13.5.0
arc            randconfig-2001-20261214    gcc-8.5.0
arc            randconfig-2001-20261215    gcc-13.5.0
arc            randconfig-2002-20261214    gcc-8.5.0
arc            randconfig-2002-20261215    gcc-13.5.0
arc            randconfig-2003-20261214    gcc-8.5.0
arc            randconfig-2003-20261215    gcc-13.5.0
arc            randconfig-2004-20261214    gcc-8.5.0
arc            randconfig-2004-20261215    gcc-13.5.0
arc            randconfig-2005-20261214    gcc-8.5.0
arc            randconfig-2005-20261215    gcc-13.5.0
arc            randconfig-2006-20261214    gcc-8.5.0
arc            randconfig-2006-20261215    clang-17
arc            randconfig-2007-20261214    gcc-8.5.0
arc            randconfig-2007-20261215    clang-17
arc            randconfig-2200-20261214    gcc-16.2.0 smatch
arc            randconfig-2200-20261215    gcc-9.5.0  smatch
arc           randconfig-r2102-20261215    gcc-8.5.0  cocci
arc           randconfig-r2103-20261215    clang-24   cocci
arc           randconfig-r2104-20261214    gcc-11.5.0 cocci
arc           randconfig-r2105-20261214    gcc-10.5.0 cocci
arc           randconfig-r2105-20261215    gcc-8.5.0  cocci
arc           randconfig-r2106-20261215    gcc-14.4.0 cocci
arc           randconfig-r2107-20261215    gcc-14.4.0 cocci
arc           randconfig-r2109-20261215    gcc-14.4.0 cocci
arc           randconfig-r2300-20261214    gcc-13.5.0 sparse
arc           randconfig-r2301-20261214    gcc-11.5.0 sparse
arc           randconfig-r2301-20261215    clang-24   sparse
arc           randconfig-r2302-20261215    gcc-8.5.0  sparse
arc           randconfig-r2308-20261215    clang-17   sparse
arc           randconfig-r2309-20261214    gcc-11.5.0 sparse
arc           randconfig-r2310-20261214    gcc-8.5.0  sparse
arc           randconfig-r2310-20261215    clang-17   sparse
arc           randconfig-r2310-20261215    gcc-10.5.0 sparse
arc           randconfig-r2311-20261214    gcc-11.5.0 sparse
arm                   axm55xx_defconfig    clang-24
arm                  clps711x_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    gcc-16.2.0
arm                integrator_defconfig    gcc-16.2.0
arm                    pxa168_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm            randconfig-2000-20261214    gcc-11.5.0
arm            randconfig-2000-20261215    clang-24
arm            randconfig-2001-20261214    gcc-11.5.0
arm            randconfig-2001-20261215    clang-24
arm            randconfig-2002-20261214    gcc-11.5.0
arm            randconfig-2002-20261215    clang-24
arm            randconfig-2003-20261214    gcc-8.5.0
arm            randconfig-2003-20261215    clang-17
arm            randconfig-2004-20261214    gcc-8.5.0
arm            randconfig-2004-20261215    clang-17
arm            randconfig-2005-20261214    gcc-8.5.0
arm            randconfig-2005-20261215    clang-17
arm            randconfig-2006-20261214    gcc-8.5.0
arm            randconfig-2006-20261215    clang-17
arm            randconfig-2200-20261214    gcc-8.5.0  smatch
arm            randconfig-2200-20261215    clang-17   smatch
arm           randconfig-r2102-20261214    clang-24   cocci
arm           randconfig-r2104-20261214    gcc-9.5.0  cocci
arm           randconfig-r2105-20261215    gcc-11.5.0 cocci
arm           randconfig-r2106-20261215    gcc-14.4.0 cocci
arm           randconfig-r2108-20261215    clang-17   cocci
arm           randconfig-r2109-20261214    gcc-11.5.0 cocci
arm           randconfig-r2111-20261214    clang-22   cocci
arm           randconfig-r2111-20261215    gcc-8.5.0  cocci
arm           randconfig-r2300-20261215    clang-21   sparse
arm           randconfig-r2301-20261214    clang-20   sparse
arm           randconfig-r2301-20261215    gcc-8.5.0  sparse
arm           randconfig-r2305-20261214    gcc-10.5.0 sparse
arm           randconfig-r2308-20261215    gcc-9.5.0  sparse
arm           randconfig-r2309-20261215    gcc-10.5.0 sparse
arm           randconfig-r2310-20261215    gcc-9.5.0  sparse
arm                       rpc_defconfig    gcc-16.2.0
arm                     stm32_defconfig    gcc-16.2.0
arm                     sunxi_defconfig    clang-21
arm                     u8500_defconfig    gcc-16.2.0
arm                   wpcm450_defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261214    gcc-11.5.0
arm64          randconfig-2000-20261215    clang-24
arm64          randconfig-2001-20261214    gcc-11.5.0
arm64          randconfig-2001-20261215    clang-24
arm64          randconfig-2002-20261214    gcc-11.5.0
arm64          randconfig-2002-20261215    clang-24
arm64          randconfig-2003-20261214    gcc-16.2.0
arm64          randconfig-2003-20261215    gcc-16.2.0
arm64          randconfig-2004-20261214    gcc-16.2.0
arm64          randconfig-2004-20261215    gcc-16.2.0
arm64          randconfig-2005-20261214    gcc-16.2.0
arm64          randconfig-2005-20261215    gcc-16.2.0
arm64          randconfig-2006-20261214    gcc-16.2.0
arm64          randconfig-2006-20261215    gcc-16.2.0
arm64          randconfig-2200-20261214    gcc-8.5.0  smatch
arm64          randconfig-2200-20261215    clang-21   smatch
arm64         randconfig-r2100-20261215    clang-24   cocci
arm64         randconfig-r2105-20261215    gcc-10.5.0 cocci
arm64         randconfig-r2105-20261215    gcc-8.5.0  cocci
arm64         randconfig-r2108-20261215    gcc-16.2.0 cocci
arm64         randconfig-r2110-20261214    clang-22   cocci
arm64         randconfig-r2111-20261215    gcc-9.5.0  cocci
arm64         randconfig-r2300-20261214    gcc-12     sparse
arm64         randconfig-r2303-20261214    gcc-11.5.0 sparse
arm64         randconfig-r2303-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2304-20261215    clang-23   sparse
arm64         randconfig-r2304-20261215    gcc-8.5.0  sparse
arm64         randconfig-r2305-20261215    clang-17   sparse
arm64         randconfig-r2306-20261214    gcc-8.5.0  sparse
arm64         randconfig-r2306-20261215    gcc-9.5.0  sparse
arm64         randconfig-r2309-20261214    clang-24   sparse
arm64         randconfig-r2309-20261214    gcc-8.5.0  sparse
arm64         randconfig-r2310-20261214    clang-24   sparse
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261214    gcc-14.4.0
csky           randconfig-2000-20261215    gcc-15.3.0
csky           randconfig-2001-20261214    gcc-14.4.0
csky           randconfig-2001-20261215    gcc-15.3.0
csky           randconfig-2002-20261214    gcc-16.2.0
csky           randconfig-2002-20261215    gcc-16.2.0
csky           randconfig-2003-20261214    gcc-16.2.0
csky           randconfig-2003-20261215    gcc-16.2.0
csky           randconfig-2200-20261214    gcc-12.5.0 smatch
csky           randconfig-2200-20261215    gcc-9.5.0  smatch
csky          randconfig-r2100-20261214    gcc-10.5.0 cocci
csky          randconfig-r2100-20261214    gcc-8.5.0  cocci
csky          randconfig-r2100-20261215    gcc-9.5.0  cocci
csky          randconfig-r2102-20261214    gcc-11.5.0 cocci
csky          randconfig-r2102-20261215    clang-24   cocci
csky          randconfig-r2104-20261214    gcc-8.5.0  cocci
csky          randconfig-r2104-20261215    clang-24   cocci
csky          randconfig-r2105-20261214    clang-24   cocci
csky          randconfig-r2107-20261214    gcc-11.5.0 cocci
csky          randconfig-r2110-20261215    gcc-14.4.0 cocci
csky          randconfig-r2302-20261214    gcc-13.5.0 sparse
csky          randconfig-r2302-20261215    gcc-12.5.0 sparse
csky          randconfig-r2302-20261215    gcc-8.5.0  sparse
csky          randconfig-r2304-20261215    clang-17   sparse
csky          randconfig-r2306-20261215    gcc-14.4.0 sparse
csky          randconfig-r2307-20261215    gcc-9.5.0  sparse
csky          randconfig-r2309-20261215    gcc-9.5.0  sparse
csky          randconfig-r2311-20261215    gcc-10.5.0 sparse
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261214    gcc-14.4.0
hexagon        randconfig-2000-20261215    gcc-15.3.0
hexagon        randconfig-2001-20261214    gcc-14.4.0
hexagon        randconfig-2001-20261215    gcc-15.3.0
hexagon        randconfig-2002-20261214    clang-18
hexagon        randconfig-2002-20261215    clang-17
hexagon        randconfig-2003-20261214    clang-18
hexagon        randconfig-2003-20261215    clang-17
hexagon        randconfig-2200-20261214    clang-24   smatch
hexagon        randconfig-2200-20261215    clang-24   smatch
hexagon       randconfig-r2102-20261214    gcc-10.5.0 cocci
hexagon       randconfig-r2105-20261215    gcc-16.2.0 cocci
hexagon       randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon       randconfig-r2111-20261215    gcc-14     cocci
hexagon       randconfig-r2300-20261215    clang-24   sparse
hexagon       randconfig-r2303-20261215    clang-23   sparse
hexagon       randconfig-r2303-20261215    clang-24   sparse
hexagon       randconfig-r2303-20261215    gcc-12.5.0 sparse
hexagon       randconfig-r2307-20261215    clang-24   sparse
hexagon       randconfig-r2308-20261215    clang-24   sparse
hexagon       randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261214    gcc-14
i386           randconfig-2000-20261215    clang-23
i386           randconfig-2001-20261214    gcc-14
i386           randconfig-2001-20261215    clang-23
i386           randconfig-2002-20261214    gcc-14
i386           randconfig-2002-20261215    clang-23
i386           randconfig-2003-20261214    gcc-14
i386           randconfig-2003-20261215    clang-23
i386           randconfig-2004-20261214    gcc-14
i386           randconfig-2004-20261215    clang-23
i386           randconfig-2005-20261214    gcc-14
i386           randconfig-2005-20261215    clang-23
i386           randconfig-2006-20261214    gcc-14
i386           randconfig-2006-20261215    clang-23
i386           randconfig-2007-20261214    gcc-14
i386           randconfig-2007-20261215    clang-23
i386           randconfig-2008-20261214    gcc-14
i386           randconfig-2008-20261215    clang-23
i386           randconfig-2009-20261214    gcc-14
i386           randconfig-2009-20261215    clang-23
i386           randconfig-2010-20261214    gcc-14
i386           randconfig-2010-20261215    clang-23
i386           randconfig-2011-20261214    gcc-14
i386           randconfig-2011-20261215    clang-23
i386           randconfig-2012-20261214    gcc-14
i386           randconfig-2012-20261215    clang-23
i386           randconfig-2100-20261214    clang-23   cocci
i386           randconfig-2100-20261215    clang-23   cocci
i386           randconfig-2101-20261214    clang-23   cocci
i386           randconfig-2101-20261215    clang-23   cocci
i386           randconfig-2102-20261214    clang-23   cocci
i386           randconfig-2102-20261215    clang-23   cocci
i386           randconfig-2103-20261214    clang-23   cocci
i386           randconfig-2103-20261215    clang-23   cocci
i386           randconfig-2104-20261214    clang-23   cocci
i386           randconfig-2104-20261215    clang-23   cocci
i386           randconfig-2105-20261214    clang-23   cocci
i386           randconfig-2105-20261215    clang-23   cocci
i386           randconfig-2200-20261214    clang-23   smatch
i386           randconfig-2200-20261215    gcc-14     smatch
i386           randconfig-2300-20261214    clang-23   sparse
i386           randconfig-2300-20261215    clang-23   sparse
i386           randconfig-2301-20261214    clang-23   sparse
i386           randconfig-2301-20261215    clang-23   sparse
i386           randconfig-2302-20261214    clang-23   sparse
i386           randconfig-2302-20261215    clang-23   sparse
i386          randconfig-r2103-20261214    gcc-10.5.0 cocci
i386          randconfig-r2104-20261215    clang-24   cocci
i386          randconfig-r2105-20261214    gcc-12.5.0 cocci
i386          randconfig-r2107-20261215    gcc-14     cocci
i386          randconfig-r2109-20261214    gcc-14.4.0 cocci
i386          randconfig-r2110-20261215    gcc-14     cocci
i386          randconfig-r2111-20261215    gcc-14.4.0 cocci
i386          randconfig-r2301-20261214    gcc-8.5.0  sparse
i386          randconfig-r2301-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    clang-17   sparse
i386          randconfig-r2303-20261215    gcc-14     sparse
i386          randconfig-r2304-20261214    gcc-12     sparse
i386          randconfig-r2304-20261215    gcc-14     sparse
i386          randconfig-r2307-20261215    gcc-8.5.0  sparse
i386          randconfig-r2311-20261214    gcc-8.5.0  sparse
loongarch                  alldefconfig    clang-17
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261214    gcc-8.5.0
loongarch      randconfig-2000-20261215    gcc-9.5.0
loongarch      randconfig-2001-20261214    gcc-8.5.0
loongarch      randconfig-2001-20261215    gcc-9.5.0
loongarch      randconfig-2002-20261214    clang-18
loongarch      randconfig-2002-20261215    clang-17
loongarch      randconfig-2003-20261214    clang-18
loongarch      randconfig-2003-20261215    clang-17
loongarch      randconfig-2200-20261215    clang-18   smatch
loongarch     randconfig-r2100-20261215    gcc-8.5.0  cocci
loongarch     randconfig-r2101-20261215    clang-24   cocci
loongarch     randconfig-r2103-20261215    gcc-11.5.0 cocci
loongarch     randconfig-r2104-20261215    gcc-9.5.0  cocci
loongarch     randconfig-r2105-20261215    clang-24   cocci
loongarch     randconfig-r2107-20261214    gcc-14.4.0 cocci
loongarch     randconfig-r2108-20261214    clang-23   cocci
loongarch     randconfig-r2111-20261215    gcc-14.4.0 cocci
loongarch     randconfig-r2300-20261215    gcc-14     sparse
loongarch     randconfig-r2300-20261215    gcc-8.5.0  sparse
loongarch     randconfig-r2301-20261215    gcc-12.5.0 sparse
loongarch     randconfig-r2302-20261214    gcc-10.5.0 sparse
loongarch     randconfig-r2307-20261214    gcc-11.5.0 sparse
loongarch     randconfig-r2309-20261215    clang-17   sparse
loongarch     randconfig-r2310-20261215    gcc-9.5.0  sparse
m68k                          defconfig    clang-22
m68k                 m5208evb_defconfig    gcc-16.2.0
m68k                 m5235evb_defconfig    gcc-16.2.0
m68k                 m5329evb_defconfig    gcc-16.2.0
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261214    gcc-13.5.0
m68k           randconfig-2000-20261215    gcc-13.5.0
m68k           randconfig-2001-20261214    gcc-13.5.0
m68k           randconfig-2001-20261215    gcc-13.5.0
m68k           randconfig-2200-20261214    gcc-13.5.0 smatch
m68k           randconfig-2200-20261215    gcc-12.5.0 smatch
m68k          randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k          randconfig-r2101-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2103-20261215    gcc-10.5.0 cocci
m68k          randconfig-r2107-20261214    clang-22   cocci
m68k          randconfig-r2108-20261215    gcc-14     cocci
m68k          randconfig-r2110-20261215    clang-17   cocci
m68k          randconfig-r2110-20261215    gcc-16.2.0 cocci
m68k          randconfig-r2110-20261215    gcc-9.5.0  cocci
m68k          randconfig-r2111-20261215    gcc-13.5.0 cocci
m68k          randconfig-r2302-20261214    gcc-11.5.0 sparse
m68k          randconfig-r2302-20261214    gcc-12     sparse
m68k          randconfig-r2304-20261214    gcc-13.5.0 sparse
m68k          randconfig-r2305-20261215    gcc-14.4.0 sparse
m68k          randconfig-r2308-20261214    gcc-11.5.0 sparse
m68k          randconfig-r2310-20261214    gcc-15.3.0 sparse
m68k          randconfig-r2310-20261215    clang-24   sparse
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261214    gcc-13.5.0
microblaze     randconfig-2000-20261215    gcc-13.5.0
microblaze     randconfig-2001-20261215    gcc-13.5.0
microblaze     randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze     randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze    randconfig-r2102-20261215    clang-24   cocci
microblaze    randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2109-20261215    gcc-9.5.0  cocci
microblaze    randconfig-r2110-20261214    clang-22   cocci
microblaze    randconfig-r2111-20261214    gcc-14.4.0 cocci
microblaze    randconfig-r2300-20261214    gcc-10.5.0 sparse
microblaze    randconfig-r2303-20261214    gcc-13.5.0 sparse
microblaze    randconfig-r2305-20261214    gcc-11.5.0 sparse
microblaze    randconfig-r2306-20261214    clang-24   sparse
microblaze    randconfig-r2307-20261214    gcc-8.5.0  sparse
microblaze    randconfig-r2308-20261215    gcc-11.5.0 sparse
microblaze    randconfig-r2309-20261215    clang-24   sparse
microblaze    randconfig-r2309-20261215    gcc-9.5.0  sparse
microblaze    randconfig-r2310-20261215    gcc-11.5.0 sparse
mips                    ath79_defconfig    clang-17
mips                  bcm47xx_defconfig    clang-17
mips                   bigsur_defconfig    clang-21
mips            cavium_octeon_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    gcc-16.2.0
mips                     ip30_defconfig    gcc-16.2.0
mips                     ip32_defconfig    clang-24
mips                maltaaprp_defconfig    clang-24
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips              maltaup_xpa_defconfig    clang-24
mips                pic32mzda_defconfig    clang-17
mips           randconfig-2000-20261214    clang-17
mips           randconfig-2000-20261215    gcc-8.5.0
mips           randconfig-2001-20261214    clang-17
mips           randconfig-2001-20261215    gcc-8.5.0
mips           randconfig-2002-20261214    clang-17
mips           randconfig-2002-20261215    gcc-8.5.0
mips           randconfig-2200-20261215    clang-17   smatch
mips          randconfig-r2100-20261214    gcc-8.5.0  cocci
mips          randconfig-r2101-20261214    clang-24   cocci
mips          randconfig-r2101-20261215    gcc-16.2.0 cocci
mips          randconfig-r2103-20261214    gcc-8.5.0  cocci
mips          randconfig-r2104-20261214    gcc-10.5.0 cocci
mips          randconfig-r2104-20261215    gcc-10.5.0 cocci
mips          randconfig-r2105-20261215    gcc-9.5.0  cocci
mips          randconfig-r2106-20261214    gcc-14.4.0 cocci
mips          randconfig-r2106-20261215    gcc-14     cocci
mips          randconfig-r2301-20261214    gcc-12     sparse
mips          randconfig-r2301-20261214    gcc-13.5.0 sparse
mips          randconfig-r2301-20261215    gcc-14     sparse
mips          randconfig-r2305-20261214    gcc-13.5.0 sparse
mips          randconfig-r2306-20261215    clang-17   sparse
mips          randconfig-r2308-20261214    clang-24   sparse
mips          randconfig-r2308-20261214    gcc-8.5.0  sparse
mips          randconfig-r2309-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261214    gcc-8.5.0  sparse
mips          randconfig-r2311-20261215    clang-17   sparse
mips          randconfig-r2311-20261215    clang-24   sparse
mips                    rb532_defconfig    clang-21
mips                 rbtx49xx_defconfig    gcc-16.2.0
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261214    gcc-8.5.0
nios2          randconfig-2000-20261215    gcc-9.5.0
nios2          randconfig-2001-20261214    gcc-8.5.0
nios2          randconfig-2001-20261215    gcc-9.5.0
nios2          randconfig-2002-20261214    clang-18
nios2          randconfig-2002-20261215    clang-17
nios2          randconfig-2003-20261214    clang-18
nios2          randconfig-2003-20261215    clang-17
nios2          randconfig-2200-20261214    gcc-8.5.0  smatch
nios2          randconfig-2200-20261215    gcc-9.5.0  smatch
nios2         randconfig-r2100-20261215    gcc-10.5.0 cocci
nios2         randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2         randconfig-r2106-20261215    gcc-16.2.0 cocci
nios2         randconfig-r2111-20261214    gcc-14.4.0 cocci
nios2         randconfig-r2301-20261214    gcc-10.5.0 sparse
nios2         randconfig-r2303-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2304-20261215    clang-24   sparse
nios2         randconfig-r2305-20261214    gcc-12     sparse
nios2         randconfig-r2305-20261215    gcc-14     sparse
nios2         randconfig-r2308-20261215    gcc-8.5.0  sparse
nios2         randconfig-r2309-20261214    gcc-15.3.0 sparse
nios2         randconfig-r2310-20261214    gcc-8.5.0  sparse
nios2         randconfig-r2311-20261215    gcc-9.5.0  sparse
openrisc             de0_nano_defconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261214    clang-17
openrisc       randconfig-2000-20261215    gcc-8.5.0
openrisc       randconfig-2001-20261214    clang-17
openrisc       randconfig-2001-20261215    gcc-8.5.0
openrisc       randconfig-2002-20261214    clang-17
openrisc       randconfig-2002-20261215    gcc-8.5.0
openrisc       randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc       randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261214    clang-24   cocci
openrisc      randconfig-r2100-20261215    clang-24   cocci
openrisc      randconfig-r2100-20261215    gcc-16.2.0 cocci
openrisc      randconfig-r2101-20261215    clang-24   cocci
openrisc      randconfig-r2102-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2104-20261215    gcc-11.5.0 cocci
openrisc      randconfig-r2105-20261214    gcc-8.5.0  cocci
openrisc      randconfig-r2105-20261215    gcc-9.5.0  cocci
openrisc      randconfig-r2109-20261215    gcc-8.5.0  cocci
openrisc      randconfig-r2111-20261215    clang-17   cocci
openrisc      randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc      randconfig-r2301-20261215    gcc-8.5.0  sparse
openrisc      randconfig-r2304-20261214    gcc-11.5.0 sparse
openrisc      randconfig-r2306-20261214    gcc-8.5.0  sparse
openrisc      randconfig-r2307-20261215    gcc-9.5.0  sparse
openrisc      randconfig-r2308-20261214    gcc-15.3.0 sparse
openrisc      randconfig-r2309-20261215    gcc-16.2.0 sparse
parisc                        defconfig    gcc-16.2.0
parisc          generic-32bit_defconfig    gcc-16.2.0
parisc         randconfig-2000-20261214    gcc-8.5.0
parisc         randconfig-2000-20261215    gcc-9.5.0
parisc         randconfig-2001-20261214    gcc-8.5.0
parisc         randconfig-2001-20261215    gcc-9.5.0
parisc         randconfig-2002-20261214    gcc-8.5.0
parisc         randconfig-2002-20261215    gcc-10.5.0
parisc         randconfig-2003-20261214    gcc-8.5.0
parisc         randconfig-2003-20261215    gcc-10.5.0
parisc         randconfig-2200-20261214    gcc-10.5.0 smatch
parisc         randconfig-2200-20261215    gcc-11.5.0 smatch
parisc        randconfig-r2100-20261215    gcc-8.5.0  cocci
parisc        randconfig-r2105-20261214    gcc-11.5.0 cocci
parisc        randconfig-r2107-20261214    clang-23   cocci
parisc        randconfig-r2109-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2109-20261215    gcc-14.4.0 cocci
parisc        randconfig-r2110-20261215    gcc-13.5.0 cocci
parisc        randconfig-r2111-20261215    gcc-16.2.0 cocci
parisc        randconfig-r2300-20261214    gcc-8.5.0  sparse
parisc        randconfig-r2301-20261215    clang-23   sparse
parisc        randconfig-r2304-20261215    clang-21   sparse
parisc        randconfig-r2304-20261215    gcc-12.5.0 sparse
parisc        randconfig-r2306-20261215    clang-24   sparse
parisc        randconfig-r2306-20261215    gcc-8.5.0  sparse
parisc        randconfig-r2309-20261215    gcc-14.4.0 sparse
parisc64                      defconfig    clang-22
powerpc              adder875_defconfig    gcc-16.2.0
powerpc              amigaone_defconfig    clang-24
powerpc             bluestone_defconfig    clang-21
powerpc             bluestone_defconfig    clang-24
powerpc              gamecube_defconfig    clang-21
powerpc           linkstation_defconfig    clang-17
powerpc           mpc8315_rdb_defconfig    gcc-16.2.0
powerpc           mpc832x_rdb_defconfig    clang-24
powerpc               powernv_defconfig    gcc-16.2.0
powerpc               rainier_defconfig    clang-21
powerpc               rainier_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261214    gcc-8.5.0
powerpc        randconfig-2000-20261215    clang-23
powerpc        randconfig-2001-20261214    gcc-8.5.0
powerpc        randconfig-2001-20261215    clang-23
powerpc        randconfig-2002-20261214    gcc-8.5.0
powerpc        randconfig-2002-20261215    clang-23
powerpc        randconfig-2003-20261214    gcc-8.5.0
powerpc        randconfig-2003-20261215    gcc-10.5.0
powerpc        randconfig-2004-20261214    gcc-8.5.0
powerpc        randconfig-2004-20261215    gcc-10.5.0
powerpc        randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc        randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc       randconfig-r2100-20261214    gcc-11.5.0 cocci
powerpc       randconfig-r2101-20261215    gcc-11.5.0 cocci
powerpc       randconfig-r2107-20261215    gcc-14.4.0 cocci
powerpc       randconfig-r2302-20261215    clang-17   sparse
powerpc       randconfig-r2305-20261214    gcc-8.5.0  sparse
powerpc       randconfig-r2305-20261215    clang-23   sparse
powerpc       randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2307-20261214    clang-24   sparse
powerpc       randconfig-r2308-20261215    gcc-10.5.0 sparse
powerpc       randconfig-r2308-20261215    gcc-14.4.0 sparse
powerpc       randconfig-r2311-20261215    gcc-11.5.0 sparse
powerpc              sam440ep_defconfig    clang-24
powerpc              socrates_defconfig    gcc-16.2.0
powerpc               stx_gp3_defconfig    gcc-16.2.0
powerpc               tqm8540_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    gcc-16.2.0
powerpc64      randconfig-2000-20261214    gcc-8.5.0
powerpc64      randconfig-2000-20261215    clang-23
powerpc64      randconfig-2001-20261214    gcc-8.5.0
powerpc64      randconfig-2001-20261215    clang-23
powerpc64      randconfig-2002-20261214    gcc-8.5.0
powerpc64      randconfig-2002-20261215    clang-23
powerpc64      randconfig-2003-20261214    gcc-8.5.0
powerpc64      randconfig-2003-20261215    gcc-10.5.0
powerpc64      randconfig-2004-20261214    gcc-8.5.0
powerpc64      randconfig-2004-20261215    gcc-10.5.0
powerpc64      randconfig-2200-20261214    gcc-11.5.0 smatch
powerpc64      randconfig-2200-20261215    clang-17   smatch
powerpc64     randconfig-r2101-20261214    gcc-10.5.0 cocci
powerpc64     randconfig-r2103-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2107-20261214    gcc-14.4.0 cocci
powerpc64     randconfig-r2107-20261215    clang-17   cocci
powerpc64     randconfig-r2108-20261215    gcc-9.5.0  cocci
powerpc64     randconfig-r2109-20261215    clang-17   cocci
powerpc64     randconfig-r2303-20261214    gcc-10.5.0 sparse
powerpc64     randconfig-r2303-20261214    gcc-8.5.0  sparse
powerpc64     randconfig-r2303-20261215    clang-21   sparse
powerpc64     randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64     randconfig-r2306-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2307-20261215    clang-17   sparse
powerpc64     randconfig-r2307-20261215    gcc-14.4.0 sparse
powerpc64     randconfig-r2309-20261215    gcc-9.5.0  sparse
powerpc64     randconfig-r2310-20261215    gcc-9.5.0  sparse
riscv                         defconfig    gcc-16.2.0
riscv          randconfig-2000-20261214    clang-20
riscv          randconfig-2000-20261215    clang-24
riscv          randconfig-2001-20261214    clang-20
riscv          randconfig-2001-20261215    clang-24
riscv          randconfig-2002-20261214    clang-20
riscv          randconfig-2002-20261215    clang-24
riscv          randconfig-2003-20261214    clang-20
riscv          randconfig-2003-20261215    clang-24
riscv          randconfig-2004-20261214    clang-20
riscv          randconfig-2004-20261215    clang-24
riscv          randconfig-2005-20261214    clang-20
riscv          randconfig-2005-20261215    clang-24
riscv          randconfig-2006-20261214    gcc-13.5.0
riscv          randconfig-2006-20261215    gcc-8.5.0
riscv          randconfig-2007-20261214    gcc-13.5.0
riscv          randconfig-2007-20261215    gcc-8.5.0
riscv          randconfig-2200-20261214    gcc-8.5.0  smatch
riscv          randconfig-2200-20261215    gcc-12.5.0 smatch
riscv         randconfig-r2100-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2103-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2104-20261214    clang-24   cocci
riscv         randconfig-r2106-20261215    gcc-8.5.0  cocci
riscv         randconfig-r2107-20261215    gcc-9.5.0  cocci
riscv         randconfig-r2108-20261214    clang-22   cocci
riscv         randconfig-r2108-20261215    gcc-13.5.0 cocci
riscv         randconfig-r2108-20261215    gcc-14.4.0 cocci
riscv         randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2110-20261214    gcc-14.4.0 cocci
riscv         randconfig-r2307-20261214    gcc-8.5.0  sparse
riscv         randconfig-r2308-20261214    gcc-8.5.0  sparse
riscv         randconfig-r2311-20261215    gcc-8.5.0  sparse
s390                    debug_defconfig    clang-17
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261214    clang-24
s390           randconfig-2000-20261215    gcc-10.5.0
s390           randconfig-2001-20261214    clang-24
s390           randconfig-2001-20261215    gcc-10.5.0
s390           randconfig-2002-20261214    clang-24
s390           randconfig-2002-20261215    gcc-10.5.0
s390           randconfig-2003-20261214    clang-24
s390           randconfig-2003-20261215    gcc-10.5.0
s390           randconfig-2004-20261214    clang-24
s390           randconfig-2004-20261215    gcc-10.5.0
s390           randconfig-2005-20261214    clang-24
s390           randconfig-2005-20261215    gcc-10.5.0
s390           randconfig-2006-20261214    gcc-13.5.0
s390           randconfig-2006-20261215    gcc-8.5.0
s390           randconfig-2007-20261214    gcc-13.5.0
s390           randconfig-2007-20261215    gcc-8.5.0
s390           randconfig-2200-20261214    gcc-13.5.0 smatch
s390           randconfig-2200-20261215    gcc-8.5.0  smatch
s390          randconfig-r2101-20261215    gcc-10.5.0 cocci
s390          randconfig-r2101-20261215    gcc-9.5.0  cocci
s390          randconfig-r2102-20261214    gcc-8.5.0  cocci
s390          randconfig-r2103-20261214    gcc-11.5.0 cocci
s390          randconfig-r2105-20261215    clang-24   cocci
s390          randconfig-r2106-20261214    clang-22   cocci
s390          randconfig-r2106-20261214    clang-23   cocci
s390          randconfig-r2107-20261215    gcc-8.5.0  cocci
s390          randconfig-r2109-20261215    gcc-16.2.0 cocci
s390          randconfig-r2110-20261215    gcc-14.4.0 cocci
s390          randconfig-r2111-20261214    clang-22   cocci
s390          randconfig-r2300-20261214    clang-20   sparse
s390          randconfig-r2302-20261215    clang-21   sparse
s390          randconfig-r2304-20261214    gcc-8.5.0  sparse
s390          randconfig-r2304-20261215    gcc-8.5.0  sparse
s390          randconfig-r2305-20261215    gcc-12.5.0 sparse
s390          randconfig-r2306-20261215    gcc-11.5.0 sparse
s390          randconfig-r2309-20261215    gcc-8.5.0  sparse
s390          randconfig-r2311-20261214    clang-24   sparse
s390          randconfig-r2311-20261215    gcc-9.5.0  sparse
s390                 zfcpdump_defconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                  dreamcast_defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                       espt_defconfig    clang-24
sh                      hp6xx_defconfig    gcc-16.2.0
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-21
sh                    r7785rp_defconfig    clang-24
sh             randconfig-2000-20261214    gcc-10.5.0
sh             randconfig-2000-20261215    gcc-15.3.0
sh             randconfig-2001-20261214    gcc-10.5.0
sh             randconfig-2001-20261215    gcc-15.3.0
sh             randconfig-2002-20261214    gcc-10.5.0
sh             randconfig-2002-20261215    gcc-15.3.0
sh             randconfig-2003-20261214    gcc-10.5.0
sh             randconfig-2003-20261215    gcc-15.3.0
sh             randconfig-2004-20261214    gcc-10.5.0
sh             randconfig-2004-20261215    gcc-15.3.0
sh             randconfig-2005-20261214    gcc-10.5.0
sh             randconfig-2005-20261215    gcc-15.3.0
sh             randconfig-2006-20261214    gcc-13.5.0
sh             randconfig-2006-20261215    gcc-8.5.0
sh             randconfig-2007-20261214    gcc-13.5.0
sh             randconfig-2007-20261215    gcc-8.5.0
sh             randconfig-2200-20261215    gcc-13.5.0 smatch
sh            randconfig-r2101-20261214    gcc-12.5.0 cocci
sh            randconfig-r2101-20261215    gcc-8.5.0  cocci
sh            randconfig-r2101-20261215    gcc-9.5.0  cocci
sh            randconfig-r2102-20261214    gcc-12.5.0 cocci
sh            randconfig-r2102-20261215    gcc-11.5.0 cocci
sh            randconfig-r2102-20261215    gcc-8.5.0  cocci
sh            randconfig-r2108-20261214    gcc-14.4.0 cocci
sh            randconfig-r2111-20261214    clang-23   cocci
sh            randconfig-r2300-20261215    clang-17   sparse
sh            randconfig-r2300-20261215    gcc-12.5.0 sparse
sh            randconfig-r2305-20261214    clang-20   sparse
sh            randconfig-r2305-20261215    clang-24   sparse
sh            randconfig-r2306-20261214    gcc-15.3.0 sparse
sh            randconfig-r2307-20261215    gcc-9.5.0  sparse
sh            randconfig-r2308-20261215    gcc-9.5.0  sparse
sh            randconfig-r2310-20261215    gcc-16.2.0 sparse
sh                     se7206_defconfig    clang-17
sh                     se7721_defconfig    clang-24
sh             sh7724_generic_defconfig    clang-24
sh                      shmin_defconfig    gcc-16.2.0
sh                       shx3_defconfig    clang-17
sparc                      alldefconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261214    clang-20
sparc          randconfig-2000-20261215    clang-21
sparc          randconfig-2001-20261214    clang-20
sparc          randconfig-2001-20261215    clang-21
sparc          randconfig-2002-20261214    gcc-14
sparc          randconfig-2002-20261215    gcc-14
sparc          randconfig-2003-20261214    gcc-14
sparc          randconfig-2003-20261215    gcc-14
sparc          randconfig-2200-20261214    gcc-12.5.0 smatch
sparc          randconfig-2200-20261215    gcc-8.5.0  smatch
sparc         randconfig-r2100-20261214    gcc-9.5.0  cocci
sparc         randconfig-r2101-20261214    gcc-8.5.0  cocci
sparc         randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc         randconfig-r2104-20261214    gcc-8.5.0  cocci
sparc         randconfig-r2104-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2105-20261214    gcc-8.5.0  cocci
sparc         randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc         randconfig-r2109-20261214    clang-22   cocci
sparc         randconfig-r2110-20261215    gcc-8.5.0  cocci
sparc         randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc         randconfig-r2302-20261215    clang-23   sparse
sparc         randconfig-r2303-20261214    gcc-12     sparse
sparc         randconfig-r2304-20261215    gcc-14.4.0 sparse
sparc         randconfig-r2308-20261215    gcc-16.2.0 sparse
sparc         randconfig-r2309-20261215    gcc-11.5.0 sparse
sparc         randconfig-r2310-20261214    gcc-11.5.0 sparse
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261214    clang-20
sparc64        randconfig-2000-20261215    clang-21
sparc64        randconfig-2001-20261214    clang-20
sparc64        randconfig-2001-20261215    clang-21
sparc64        randconfig-2002-20261214    gcc-14
sparc64        randconfig-2002-20261215    gcc-14
sparc64        randconfig-2003-20261214    gcc-14
sparc64        randconfig-2003-20261215    gcc-14
sparc64        randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64        randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261215    gcc-9.5.0  cocci
sparc64       randconfig-r2103-20261214    gcc-9.5.0  cocci
sparc64       randconfig-r2103-20261215    clang-24   cocci
sparc64       randconfig-r2105-20261214    gcc-9.5.0  cocci
sparc64       randconfig-r2107-20261215    gcc-16.2.0 cocci
sparc64       randconfig-r2108-20261214    clang-22   cocci
sparc64       randconfig-r2109-20261214    clang-23   cocci
sparc64       randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64       randconfig-r2300-20261214    gcc-11.5.0 sparse
sparc64       randconfig-r2305-20261215    gcc-8.5.0  sparse
sparc64       randconfig-r2307-20261215    gcc-10.5.0 sparse
sparc64       randconfig-r2310-20261214    gcc-8.5.0  sparse
sparc64       randconfig-r2311-20261215    gcc-14.4.0 sparse
um                            defconfig    gcc-14
um                       i386_defconfig    clang-21
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261214    clang-20
um             randconfig-2000-20261215    clang-21
um             randconfig-2001-20261214    clang-20
um             randconfig-2001-20261215    clang-21
um             randconfig-2002-20261214    gcc-14
um             randconfig-2002-20261215    gcc-14
um             randconfig-2003-20261214    gcc-14
um             randconfig-2003-20261215    gcc-14
um             randconfig-2200-20261215    gcc-14     smatch
um            randconfig-r2101-20261214    gcc-9.5.0  cocci
um            randconfig-r2102-20261214    gcc-14.4.0 cocci
um            randconfig-r2103-20261214    clang-24   cocci
um            randconfig-r2106-20261215    clang-17   cocci
um            randconfig-r2106-20261215    gcc-9.5.0  cocci
um            randconfig-r2302-20261215    clang-24   sparse
um            randconfig-r2302-20261215    gcc-14.4.0 sparse
um            randconfig-r2303-20261215    gcc-14.4.0 sparse
um            randconfig-r2304-20261214    clang-20   sparse
um            randconfig-r2305-20261215    clang-21   sparse
um            randconfig-r2306-20261215    gcc-9.5.0  sparse
um            randconfig-r2308-20261215    gcc-9.5.0  sparse
um            randconfig-r2311-20261215    gcc-16.2.0 sparse
um                     x86_64_defconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261214    gcc-14
x86_64         randconfig-2000-20261215    gcc-14
x86_64         randconfig-2001-20261214    gcc-14
x86_64         randconfig-2001-20261215    gcc-14
x86_64         randconfig-2002-20261214    gcc-14
x86_64         randconfig-2002-20261215    gcc-14
x86_64         randconfig-2003-20261214    gcc-14
x86_64         randconfig-2003-20261215    gcc-14
x86_64         randconfig-2004-20261214    gcc-14
x86_64         randconfig-2004-20261215    gcc-14
x86_64         randconfig-2005-20261214    gcc-14
x86_64         randconfig-2005-20261215    gcc-14
x86_64         randconfig-2006-20261214    gcc-14
x86_64         randconfig-2006-20261215    gcc-14
x86_64         randconfig-2007-20261214    gcc-14
x86_64         randconfig-2007-20261215    gcc-14
x86_64         randconfig-2008-20261214    gcc-14
x86_64         randconfig-2008-20261215    gcc-14
x86_64         randconfig-2009-20261214    gcc-14
x86_64         randconfig-2009-20261215    gcc-14
x86_64         randconfig-2010-20261214    gcc-14
x86_64         randconfig-2010-20261215    gcc-14
x86_64         randconfig-2011-20261214    gcc-14
x86_64         randconfig-2011-20261215    gcc-14
x86_64         randconfig-2100-20261214    clang-23   cocci
x86_64         randconfig-2100-20261215    gcc-14     cocci
x86_64         randconfig-2101-20261214    clang-23   cocci
x86_64         randconfig-2101-20261215    gcc-14     cocci
x86_64         randconfig-2102-20261214    clang-23   cocci
x86_64         randconfig-2102-20261215    gcc-14     cocci
x86_64         randconfig-2103-20261214    clang-23   cocci
x86_64         randconfig-2103-20261215    gcc-14     cocci
x86_64         randconfig-2104-20261214    clang-23   cocci
x86_64         randconfig-2104-20261215    gcc-14     cocci
x86_64         randconfig-2105-20261214    clang-23   cocci
x86_64         randconfig-2105-20261215    gcc-14     cocci
x86_64         randconfig-2200-20261214    gcc-14     smatch
x86_64         randconfig-2200-20261215    clang-23   smatch
x86_64         randconfig-2300-20261214    clang-23   sparse
x86_64         randconfig-2300-20261215    clang-23   sparse
x86_64         randconfig-2301-20261214    clang-23   sparse
x86_64         randconfig-2301-20261215    clang-23   sparse
x86_64         randconfig-2302-20261214    clang-23   sparse
x86_64         randconfig-2302-20261215    clang-23   sparse
x86_64        randconfig-r2101-20261214    gcc-11.5.0 cocci
x86_64        randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2102-20261214    gcc-8.5.0  cocci
x86_64        randconfig-r2102-20261215    gcc-10.5.0 cocci
x86_64        randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2106-20261214    gcc-14.4.0 cocci
x86_64        randconfig-r2107-20261215    gcc-13.5.0 cocci
x86_64        randconfig-r2109-20261214    clang-22   cocci
x86_64        randconfig-r2110-20261214    clang-23   cocci
x86_64        randconfig-r2301-20261215    gcc-14.4.0 sparse
x86_64        randconfig-r2302-20261214    gcc-8.5.0  sparse
x86_64        randconfig-r2303-20261214    clang-20   sparse
x86_64        randconfig-r2305-20261215    gcc-8.5.0  sparse
x86_64        randconfig-r2307-20261214    gcc-15.3.0 sparse
x86_64        randconfig-r2310-20261215    gcc-14.4.0 sparse
x86_64        randconfig-r2311-20261214    gcc-15.3.0 sparse
x86_64        randconfig-r2311-20261214    gcc-8.5.0  sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa                     alldefconfig    clang-24
xtensa            cadence_csp_defconfig    clang-24
xtensa         randconfig-2000-20261214    gcc-14.4.0
xtensa         randconfig-2000-20261215    gcc-15.3.0
xtensa         randconfig-2001-20261214    gcc-14.4.0
xtensa         randconfig-2001-20261215    gcc-15.3.0
xtensa         randconfig-2002-20261214    gcc-14
xtensa         randconfig-2002-20261215    gcc-14
xtensa         randconfig-2003-20261214    gcc-14
xtensa         randconfig-2003-20261215    gcc-14
xtensa         randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa        randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2100-20261215    gcc-11.5.0 cocci
xtensa        randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa        randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2103-20261214    gcc-8.5.0  cocci
xtensa        randconfig-r2103-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2104-20261215    gcc-16.2.0 cocci
xtensa        randconfig-r2107-20261214    clang-22   cocci
xtensa        randconfig-r2108-20261215    gcc-14.4.0 cocci
xtensa        randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa        randconfig-r2302-20261214    clang-20   sparse
xtensa        randconfig-r2302-20261215    gcc-14     sparse
xtensa        randconfig-r2304-20261214    gcc-10.5.0 sparse
xtensa        randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa        randconfig-r2310-20261215    gcc-8.5.0  sparse
xtensa                   virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
