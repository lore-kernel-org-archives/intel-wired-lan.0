Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00355606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 09:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g4WL+QFK;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwAjvObP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF0268517D;
	Fri,  4 Dec 2026 09:30:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDYXL3rg05CX; Fri,  4 Dec 2026 09:30:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04D0585184
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796376646;
	b=fXLYmttxI1LbveLfJIcyl1C7u6KTk+VNl+ZGRddIvsP0CvQtgqTcpYdomIb7kjKWaJcO
	 HPVtBtlxgUmxFEPpJezrfZ7cBf8tAIfT4W4ym8Ez8YhRZqBeUp6nIqL09ClqYPboaDP1D
	 mivvxAedekfg/EJ/h4lmN8CGgIEe44VBAGzLpEHGF5RnRb/kN7CXqNuJbNdgT0zfq2WMm
	 FQPFEvDQfZYbg+YaD7tiwuGx87muPf+oJhFAaE3rtjUHG2S/jwGoDEJpF7LJ2T5QA1EJy
	 kfwirKpUVGk3NpU7v5nrkQ5rgVtMj0Z8dPhv1naQRHayFChRxZtejglU+HeaoYFdOig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796376646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=F64rEjAJlkkCBiF6CtuD3FnH61jWPBANu5UPWEav+RE=;
	b=IgggmidjDoNJvQ6Qt7o1y5w1N/BHyLJHsx7KP+8SE1yXNHeciub9wrgePCME231In9m4
	 jFNDaqCcsd8IYl8o4KM1ZylvCzvD0DO46sBCmD2gaOF5Im4Ely95OoFYRHvXX1xGRmYu1
	 pmtw4pRqkYCxHpeGquvM/xp/9tSZL7H+2COf6+qixG+I2O3G/VYFahqO175AI1RtIHLxy
	 vF1UjRXX2FfKgCArBEg93eINOFCHsnJw+slgcBWWlWu6cBCuxcuCC3zOwLmrdLz4aWw9e
	 kCHw5VNMkuZ4Q483s9NErJ58Gqq/C9l5GEOtl8k61vIfNYQqFn/XU6/IXJy+2kfI5zA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwAjvObP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796376646;
	bh=F64rEjAJlkkCBiF6CtuD3FnH61jWPBANu5UPWEav+RE=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g4WL+QFKZ+WiPZ91vgFBkAvyYS3Jp+x6zAKpfF3dwDlmx+mpoNjetToIHkOHUgXke
	 zAjn1KmbfsbpJ5YPYseIgLR8yqSZEXxJIU+44sFZr8CKu5CrZc3vFF1Dgx46RFCbin
	 sS9rHhv9IWslfTbXPYosn/wriZLV7fwOooxvcdCXGG9WgqAq414eP0WfqDADW2LXOY
	 jHYkrkQ5NKP2c51JILpRZUiPgow+afDQBnGErMs3G+ek9n33QfWcLmbVc62C6JWJUL
	 oBQNot3dOMRd8UcpXyl/mMNXk3UrVDkMgAi6Jiz7usqpL1E5uNcc2CJeMjFBGQqhqN
	 7bC9Am7ewFxgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04D0585184;
	Fri,  4 Dec 2026 09:30:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 782D22A8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7597B85184
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PxweaJbm7eGA for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 09:30:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA2518517D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=SwAjvObP
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA2518517D
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 09:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376643; x=1827912643; h=date:from:to:subject:message-id;
 bh=F64rEjAJlkkCBiF6CtuD3FnH61jWPBANu5UPWEav+RE=;
 b=SwAjvObPH4ZUKKm2q/zi2GXNNxS3kIXD12KtHW5uT9tfu/jV9GoqFq1/
 91s7hUWrTrfO04Y0ef3kgQJnoQHJzObGRF2Q/xVKORCjkfxm2KGcSJyP+
 UnOaxFWhurPNiGcLtTlaINhxJGNm5CTwK5wSE25C/Zj0tXzhMyyH3EWCX
 7Cgjcndvy+Y32kHUirsvQ44LTBohw31ChaQWydQCY0quMqGpuo81TJDgb
 N2TUAhF4VuycBS9bQ3e+yV3xrW+bO3t/iao5eidKX0B6UgmR1Y+M3uDBa
 RKcNJkiS2PWmclcnBMPOHpXl6o1CSwPP5SS6wFlKxy/E1cyX0obSGpgAX Q==;
X-CSE-ConnectionGUID: XPWuOp+RR2ub26+vfAsjCA==
X-CSE-MsgGUID: vxHNwbwxTnq4suzV/UfjzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5327784"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5327784"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:30:41 -0800
X-CSE-ConnectionGUID: AnPC79dvRq6+eEc1deu0IQ==
X-CSE-MsgGUID: uA9wQoz9RD+NPtebXsxfWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14342563"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa006.fm.intel.com with ESMTP; 04 Dec 2026 01:30:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZPcf-00000001jrJ-3LrJ;
 Fri, 04 Dec 2026 09:30:33 +0000
Date: Fri, 04 Dec 2026 17:29:39 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:main] BUILD SUCCESS
 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
Message-ID: <20261204172939.u9bXjhlE-lkp@intel.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git main
branch HEAD: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b  rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

elapsed time: 1232m

configs tested: 635
configs skipped: 12

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2102-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2105-20261203    gcc-14.4.0 cocci
alpha                randconfig-r2106-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2301-20261203    clang-22   sparse
alpha                randconfig-r2304-20261204    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    clang-17
arc                   randconfig-1000-20261204    gcc-14.4.0
arc                   randconfig-1001-20261204    gcc-14.4.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261203    gcc-12.5.0 cocci
arc                  randconfig-r2105-20261204    clang-24   cocci
arc                  randconfig-r2106-20261204    gcc-8.5.0  cocci
arc                  randconfig-r2301-20261203    gcc-11.5.0 sparse
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2304-20261203    clang-22   sparse
arc                  randconfig-r2305-20261204    clang-24   sparse
arc                  randconfig-r2306-20261203    gcc-8.5.0  sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                           exynos_defconfig    clang-24
arm                        imx_v6_v7_defconfig    clang-24
arm                       jornada720_defconfig    clang-24
arm                          lpc32xx_defconfig    clang-17
arm                        multi_v4t_defconfig    clang-24
arm                          mv78xx0_defconfig    clang-24
arm                            omap1_defconfig    clang-24
arm                           pxa168_defconfig    clang-24
arm                   randconfig-1000-20261204    gcc-14.4.0
arm                   randconfig-1001-20261204    gcc-14.4.0
arm                   randconfig-1002-20261204    gcc-14.4.0
arm                   randconfig-1003-20261204    gcc-14.4.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm                  randconfig-r2103-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261203    gcc-12.5.0 cocci
arm                  randconfig-r2108-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2302-20261204    clang-24   sparse
arm                  randconfig-r2302-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2303-20261203    gcc-16.2.0 sparse
arm                  randconfig-r2311-20261203    gcc-8.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261204    clang-20
arm64                 randconfig-1001-20261204    clang-20
arm64                 randconfig-1002-20261204    clang-20
arm64                 randconfig-1003-20261204    clang-20
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2101-20261203    clang-22   cocci
arm64                randconfig-r2109-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2111-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2111-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2300-20261203    gcc-12.5.0 sparse
arm64                randconfig-r2302-20261203    clang-22   sparse
arm64                randconfig-r2305-20261203    gcc-9.5.0  sparse
arm64                randconfig-r2306-20261203    clang-19   sparse
csky                              alldefconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-24
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261204    clang-20
csky                  randconfig-1001-20261204    clang-20
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261203    gcc-13.5.0 cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2109-20261203    gcc-11.5.0 cocci
csky                 randconfig-r2302-20261203    gcc-12.5.0 sparse
csky                 randconfig-r2305-20261203    gcc-11.5.0 sparse
csky                 randconfig-r2305-20261203    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261203    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2103-20261203    gcc-12.5.0 cocci
hexagon              randconfig-r2104-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2105-20261203    gcc-13.5.0 cocci
hexagon              randconfig-r2105-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2108-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2300-20261203    clang-22   sparse
hexagon              randconfig-r2302-20261203    clang-22   sparse
hexagon              randconfig-r2302-20261203    gcc-11.5.0 sparse
hexagon              randconfig-r2307-20261203    gcc-8.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2100-20261204    clang-24   cocci
i386                 randconfig-r2104-20261204    clang-24   cocci
i386                 randconfig-r2107-20261203    gcc-16.2.0 cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2103-20261203    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261203    clang-24   cocci
loongarch            randconfig-r2107-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2111-20261203    clang-22   cocci
loongarch            randconfig-r2307-20261203    clang-20   sparse
loongarch            randconfig-r2308-20261203    gcc-14     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    clang-17
m68k                         m5307c3_defconfig    clang-24
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2101-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2102-20261203    gcc-12.5.0 cocci
m68k                 randconfig-r2106-20261203    gcc-16.2.0 cocci
m68k                 randconfig-r2107-20261204    gcc-10.5.0 cocci
m68k                 randconfig-r2107-20261204    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261203    gcc-11.5.0 sparse
m68k                 randconfig-r2302-20261203    gcc-16.2.0 sparse
m68k                 randconfig-r2305-20261204    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2103-20261203    gcc-14.4.0 cocci
microblaze           randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2109-20261203    clang-22   cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2304-20261203    gcc-12.5.0 sparse
microblaze           randconfig-r2304-20261203    gcc-16.2.0 sparse
microblaze           randconfig-r2307-20261203    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                           malta_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2100-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-24   cocci
mips                 randconfig-r2102-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261204    clang-24   cocci
mips                 randconfig-r2104-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2106-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261203    clang-22   sparse
mips                 randconfig-r2303-20261203    gcc-12.5.0 sparse
mips                 randconfig-r2307-20261203    clang-19   sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261203    gcc-8.5.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261203    clang-24   cocci
nios2                randconfig-r2101-20261203    gcc-12.5.0 cocci
nios2                randconfig-r2101-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261204    gcc-10.5.0 cocci
nios2                randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    clang-24   cocci
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2110-20261203    clang-22   cocci
openrisc             randconfig-r2300-20261204    clang-24   sparse
openrisc             randconfig-r2305-20261203    gcc-11.5.0 sparse
openrisc             randconfig-r2308-20261203    clang-19   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261203    gcc-14.4.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261203    gcc-12.5.0
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261203    clang-22   cocci
parisc               randconfig-r2104-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2106-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261203    gcc-13.5.0 cocci
parisc               randconfig-r2109-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2302-20261203    gcc-11.5.0 sparse
parisc               randconfig-r2311-20261203    clang-19   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       arches_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    clang-17
powerpc                      kmeter1_defconfig    clang-24
powerpc                     mvme5100_defconfig    clang-24
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261203    gcc-14.4.0 cocci
powerpc              randconfig-r2102-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2106-20261203    gcc-16.2.0 cocci
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261204    gcc-10.5.0 cocci
powerpc              randconfig-r2305-20261203    clang-22   sparse
powerpc              randconfig-r2310-20261203    clang-19   sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      sequoia_defconfig    gcc-16.2.0
powerpc                      skiroot_defconfig    clang-24
powerpc                      tqm8540_defconfig    clang-24
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261203    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261203    clang-24   cocci
powerpc64            randconfig-r2110-20261203    gcc-11.5.0 cocci
powerpc64            randconfig-r2303-20261204    clang-24   sparse
powerpc64            randconfig-r2303-20261204    gcc-16.2.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261204    gcc-16.2.0
riscv                 randconfig-1001-20261204    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2101-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2106-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261203    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2301-20261204    clang-24   sparse
riscv                randconfig-r2304-20261203    gcc-11.5.0 sparse
riscv                randconfig-r2306-20261203    clang-20   sparse
riscv                randconfig-r2310-20261203    clang-20   sparse
s390                              alldefconfig    clang-24
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-24
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261204    gcc-16.2.0
s390                  randconfig-1001-20261204    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261203    clang-24   cocci
s390                 randconfig-r2101-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2101-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2103-20261203    clang-22   cocci
s390                 randconfig-r2103-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2105-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261203    clang-22   cocci
s390                 randconfig-r2108-20261203    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2309-20261203    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                                j2_defconfig    clang-17
sh                  kfr2r09-romimage_defconfig    clang-17
sh                           kfr2r09_defconfig    clang-17
sh                    randconfig-1000-20261204    gcc-16.2.0
sh                    randconfig-1001-20261204    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2110-20261204    gcc-10.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-8.5.0  cocci
sh                   randconfig-r2111-20261203    gcc-16.2.0 cocci
sh                   randconfig-r2304-20261203    clang-22   sparse
sh                   randconfig-r2304-20261204    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261203    gcc-8.5.0  sparse
sh                           rsk7201_defconfig    clang-24
sh                       rts7751r2d1_defconfig    clang-17
sh                              sh03_defconfig    clang-24
sh                            sh2007_defconfig    clang-24
sh                             titan_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261204    clang-24
sparc                 randconfig-1001-20261204    clang-24
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2000-20261203    gcc-12.5.0
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2001-20261203    gcc-8.5.0
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2100-20261203    clang-22   cocci
sparc                randconfig-r2104-20261204    gcc-10.5.0 cocci
sparc                randconfig-r2300-20261203    gcc-16.2.0 sparse
sparc                randconfig-r2301-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2303-20261203    gcc-11.5.0 sparse
sparc                randconfig-r2305-20261203    gcc-12.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261204    clang-24
sparc64               randconfig-1001-20261204    clang-24
sparc64               randconfig-2000-20261203    clang-20
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2001-20261203    gcc-11.5.0
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    gcc-10.5.0 cocci
sparc64              randconfig-r2104-20261203    gcc-12.5.0 cocci
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261203    clang-22   cocci
sparc64              randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc64              randconfig-r2108-20261204    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261204    gcc-8.5.0  cocci
sparc64              randconfig-r2308-20261203    gcc-8.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261204    clang-24
um                    randconfig-1001-20261204    clang-24
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2000-20261203    gcc-14
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2106-20261203    gcc-11.5.0 cocci
um                   randconfig-r2107-20261203    gcc-8.5.0  cocci
um                   randconfig-r2107-20261204    gcc-8.5.0  cocci
um                   randconfig-r2108-20261204    gcc-10.5.0 cocci
um                   randconfig-r2110-20261203    gcc-16.2.0 cocci
um                   randconfig-r2111-20261204    gcc-10.5.0 cocci
um                   randconfig-r2303-20261203    clang-22   sparse
um                   randconfig-r2309-20261203    clang-19   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2102-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2105-20261203    clang-22   cocci
x86_64               randconfig-r2106-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2108-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2301-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2306-20261203    gcc-14     sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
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
xtensa                        common_defconfig    clang-24
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261204    clang-24
xtensa                randconfig-1001-20261204    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261203    clang-22   cocci
xtensa               randconfig-r2102-20261203    gcc-14.4.0 cocci
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2107-20261203    gcc-11.5.0 cocci
xtensa               randconfig-r2110-20261204    gcc-10.5.0 cocci
xtensa               randconfig-r2301-20261203    gcc-16.2.0 sparse
xtensa               randconfig-r2301-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2304-20261203    gcc-11.5.0 sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261203    clang-20   sparse
xtensa                          virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
