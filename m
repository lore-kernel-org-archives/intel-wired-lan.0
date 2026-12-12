Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46955606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Axe0kZ5f;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhrYr7Ah
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16A8840BE6;
	Sat, 12 Dec 2026 01:47:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oLUkgcDsnTJv; Sat, 12 Dec 2026 01:47:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C1ED40C30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797040023;
	b=P1y/cTJzHV77SrB8LhUc8KoVb+8sS/8hyeztpppa9bApTzn16TEXjEGtv1YrwtCS1c1N
	 mRzAW/yO6s/4I21CzpDZsHsJiD9gVzIM41m6NOs4bXO6h0rK25xQ06n7SRE3kYO8lfnX/
	 m3XNn0E3Xa4eL6vb2gDLbP+xZd+CzqCmpt2RfBXekHIbaylXl9yoezTuoGsaswMoo34pt
	 DGiIrV2aH1adgXT+AJLpbYAHUht3LYYjo76dshv+AKQHyH0wPAt0L0aLoG7iAnZqNsUkd
	 egom6Z2VMgHRNkqCsHAeUU58ztoI8/ZdqFfXWqysn53/KubpMybpYd8uCUQ2jGFhdcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797040023;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=W7/0gbQBKd0x7B4Ez8SOt23+1k81QlaYbdUf2xwuxyM=;
	b=XGQrME01E7Cq9MQlhY9ZrRaImwQGek7a91FYW0fLL0skTgphtcwAOGPX1bpJmR1oDdbw
	 Wh+/zGLdjJpmKtrRAPHLuiTFCNaQVKQl5teBSCQsHE1iXtGP3v8kCKAVWgGPpHh/v83ZF
	 wbuy25StiWddmpy2Q2O9Kp5lQK2x1p+7Jk+DV2iyskJiIjmhRK69//xYhZGE5MW1GAXNc
	 fwRVJDtKKT0U5tsCbWettUoJY0hS86R0ff/qenI9B0stqBUdHp7Ry0my3WHq366S3Px/r
	 W8UrZLgtntHSa/EqCSEHM7SLnVYJdpwxP0OWK6ZMHLm4NoLkbB2sLXFoi5qWCQFqJRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhrYr7Ah;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797040023;
	bh=W7/0gbQBKd0x7B4Ez8SOt23+1k81QlaYbdUf2xwuxyM=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Axe0kZ5fktPpN3FU10QM8pIE2VKzPr7MClUjFEmHpaCSgYFZhFC6OIGiZGMtyKpw8
	 Rh9/vVUFsbs2pP7BKwicMtJova/vru65spugEkdEzD3YJxjyUy04DQ0bpWyb0aE6vw
	 drnLUIjEBStVUqbSbUyhxbaln9yLvyJ55zZxvZe5WEUPrkx9Nt59CA+B+KypuGxFrT
	 hUxve5Vf4jFPDirAAdnoJmINatkhKh69WEdDX5iSjYT3dnhR24hN8lgo8pg9xI3+Pd
	 h6u7OfAldkIgvWz8Id5A54LRtwqLjEsKHAk8e29XtbmFy/XAzGae+Zvvnm9j64m1Mn
	 gmn1I3ZKhIl4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C1ED40C30;
	Sat, 12 Dec 2026 01:47:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 92EE036A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:47:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8FDB940C30
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:47:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SahVz8aWAqUJ for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:46:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AC0040BE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=HhrYr7Ah
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AC0040BE6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797040019; x=1828576019; h=date:from:to:subject:message-id;
 bh=W7/0gbQBKd0x7B4Ez8SOt23+1k81QlaYbdUf2xwuxyM=;
 b=HhrYr7AhL/UDpZ8z3YYr+1v28tm52FgK519t11AvCoK+hIEPR6WP94hL
 5kOELfImFzITnzr3F/tJ7xBNPpUV3cBxK0Ql/TXs/Ybdr3hoC/YbAevyb
 Y+txdt0bWvh7fC0bxpVYUgExDeIkizebq56jWe7ZPAnRAonOyeT9ioqK6
 vDbPHdToofZdA43rSYpfydusL8UQuzNyu1mpYV2hVZ3/4nZQ/vPZLUSCs
 7PzXgDKPtHjzD/lwVi35LLeSmnN3pnq3Uzt34356xMPiP2LQYS284bsKe
 +H5sZtIfEHj/03H94Ie/QQkYO6lT84jd8++Ax+B39qpmbTIsd6wDWMpzz A==;
X-CSE-ConnectionGUID: fXnnFA2yS7GaHr1y9gHjpQ==
X-CSE-MsgGUID: EBIX1MfySpqSxORMo3y+BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6086819"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6086819"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 17:46:58 -0800
X-CSE-ConnectionGUID: 1wrsy+/ESxOdde4QGdIp9Q==
X-CSE-MsgGUID: cwomHsa7SKaWpwR1ffFM9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15983310"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 17:46:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xcCCM-00000000BdB-42Fn;
 Sat, 12 Dec 2026 01:46:54 +0000
Date: Sat, 12 Dec 2026 09:45:56 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:100GbE] BUILD SUCCESS
 caf6c357bc844b9956419906eece30381f52a31a
Message-ID: <20261212094556.TaBPysvN-lkp@intel.com>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git 100GbE
branch HEAD: caf6c357bc844b9956419906eece30381f52a31a  MAINTAINERS: add legacy drivers entry

elapsed time: 1279m

configs tested: 638
configs skipped: 36

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      alldefconfig    gcc-16.2.0
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-16.2.0
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261211    gcc-8.5.0
alpha          randconfig-2001-20261211    gcc-8.5.0
alpha          randconfig-2200-20261211    gcc-8.5.0  smatch
alpha         randconfig-r2102-20261211    clang-24   cocci
alpha         randconfig-r2105-20261211    gcc-10.5.0 cocci
alpha         randconfig-r2108-20261211    gcc-8.5.0  cocci
alpha         randconfig-r2109-20261211    clang-22   cocci
alpha         randconfig-r2109-20261211    gcc-10.5.0 cocci
alpha         randconfig-r2109-20261211    gcc-8.5.0  cocci
alpha         randconfig-r2302-20261211    gcc-11.5.0 sparse
alpha         randconfig-r2302-20261211    gcc-8.5.0  sparse
alpha         randconfig-r2303-20261211    gcc-14     sparse
alpha         randconfig-r2303-20261211    gcc-16.2.0 sparse
alpha         randconfig-r2304-20261211    gcc-13.5.0 sparse
arc                        alldefconfig    gcc-16.2.0
arc                        allmodconfig    clang-24
arc                        allmodconfig    gcc-16.2.0
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    clang-24
arc                        allyesconfig    gcc-16.2.0
arc                axs103_smp_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc            randconfig-2000-20261211    gcc-8.5.0
arc            randconfig-2001-20261211    gcc-8.5.0
arc            randconfig-2002-20261211    gcc-8.5.0
arc            randconfig-2003-20261211    gcc-8.5.0
arc            randconfig-2004-20261211    gcc-8.5.0
arc            randconfig-2005-20261211    gcc-8.5.0
arc            randconfig-2006-20261211    clang-19
arc            randconfig-2006-20261211    clang-24
arc            randconfig-2007-20261211    clang-19
arc            randconfig-2007-20261211    clang-24
arc            randconfig-2200-20261211    gcc-9.5.0  smatch
arc           randconfig-r2105-20261211    gcc-9.5.0  cocci
arc           randconfig-r2107-20261211    gcc-8.5.0  cocci
arc           randconfig-r2110-20261211    gcc-8.5.0  cocci
arc           randconfig-r2300-20261211    gcc-14     sparse
arc           randconfig-r2302-20261211    gcc-13.5.0 sparse
arc           randconfig-r2302-20261211    gcc-14     sparse
arc           randconfig-r2307-20261211    gcc-8.5.0  sparse
arc           randconfig-r2311-20261211    gcc-10.5.0 sparse
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                   at91_dt_defconfig    clang-17
arm                   at91_dt_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                      hisi_defconfig    gcc-16.2.0
arm                  keystone_defconfig    gcc-16.2.0
arm             milbeaut_m10v_defconfig    gcc-16.2.0
arm                 multi_v4t_defconfig    gcc-16.2.0
arm                  mvebu_v7_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm                      qcom_defconfig    gcc-16.2.0
arm            randconfig-2000-20261211    clang-21
arm            randconfig-2000-20261211    clang-24
arm            randconfig-2001-20261211    clang-21
arm            randconfig-2001-20261211    clang-24
arm            randconfig-2002-20261211    clang-21
arm            randconfig-2002-20261211    clang-24
arm            randconfig-2003-20261211    clang-19
arm            randconfig-2003-20261211    clang-24
arm            randconfig-2004-20261211    clang-19
arm            randconfig-2004-20261211    clang-24
arm            randconfig-2005-20261211    clang-19
arm            randconfig-2005-20261211    clang-24
arm            randconfig-2006-20261211    clang-19
arm            randconfig-2006-20261211    clang-24
arm            randconfig-2200-20261211    gcc-8.5.0  smatch
arm           randconfig-r2102-20261211    gcc-8.5.0  cocci
arm           randconfig-r2103-20261211    gcc-15.3.0 cocci
arm           randconfig-r2106-20261211    gcc-15.3.0 cocci
arm           randconfig-r2300-20261211    gcc-11.5.0 sparse
arm           randconfig-r2300-20261211    gcc-8.5.0  sparse
arm           randconfig-r2302-20261211    clang-24   sparse
arm           randconfig-r2305-20261211    gcc-8.5.0  sparse
arm           randconfig-r2307-20261211    clang-17   sparse
arm                   s5pv210_defconfig    gcc-16.2.0
arm                 spear13xx_defconfig    gcc-16.2.0
arm                  spear3xx_defconfig    gcc-16.2.0
arm                  spear6xx_defconfig    gcc-16.2.0
arm                     stm32_defconfig    gcc-16.2.0
arm64                      allmodconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261211    clang-21
arm64          randconfig-2000-20261211    clang-24
arm64          randconfig-2001-20261211    clang-21
arm64          randconfig-2001-20261211    clang-24
arm64          randconfig-2002-20261211    clang-21
arm64          randconfig-2002-20261211    clang-24
arm64          randconfig-2003-20261211    gcc-9.5.0
arm64          randconfig-2004-20261211    gcc-9.5.0
arm64          randconfig-2005-20261211    gcc-9.5.0
arm64          randconfig-2006-20261211    gcc-9.5.0
arm64         randconfig-r2100-20261211    gcc-8.5.0  cocci
arm64         randconfig-r2103-20261211    clang-24   cocci
arm64         randconfig-r2106-20261211    clang-17   cocci
arm64         randconfig-r2111-20261211    gcc-10.5.0 cocci
arm64         randconfig-r2301-20261211    gcc-11.5.0 sparse
arm64         randconfig-r2302-20261211    gcc-12.5.0 sparse
arm64         randconfig-r2303-20261211    gcc-12.5.0 sparse
arm64         randconfig-r2303-20261211    gcc-16.2.0 sparse
arm64         randconfig-r2305-20261211    gcc-16.2.0 sparse
arm64         randconfig-r2306-20261211    gcc-10.5.0 sparse
arm64         randconfig-r2306-20261211    gcc-9.5.0  sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261211    gcc-11.5.0
csky           randconfig-2001-20261211    gcc-11.5.0
csky           randconfig-2002-20261211    gcc-9.5.0
csky           randconfig-2003-20261211    gcc-9.5.0
csky           randconfig-2200-20261211    gcc-9.5.0  smatch
csky          randconfig-r2100-20261211    gcc-10.5.0 cocci
csky          randconfig-r2102-20261211    gcc-15.3.0 cocci
csky          randconfig-r2300-20261211    gcc-16.2.0 sparse
hexagon                    allmodconfig    gcc-16.2.0
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261211    gcc-11.5.0
hexagon        randconfig-2001-20261211    gcc-11.5.0
hexagon        randconfig-2002-20261211    clang-24
hexagon        randconfig-2003-20261211    clang-24
hexagon        randconfig-2200-20261211    clang-20   smatch
hexagon       randconfig-r2100-20261211    clang-24   cocci
hexagon       randconfig-r2101-20261211    gcc-8.5.0  cocci
hexagon       randconfig-r2102-20261211    clang-24   cocci
hexagon       randconfig-r2104-20261211    clang-24   cocci
hexagon       randconfig-r2107-20261211    gcc-8.5.0  cocci
hexagon       randconfig-r2307-20261211    gcc-10.5.0 sparse
hexagon       randconfig-r2308-20261211    gcc-10.5.0 sparse
hexagon       randconfig-r2310-20261211    gcc-10.5.0 sparse
i386                       allmodconfig    clang-22
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    clang-22
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261211    clang-22
i386           randconfig-2001-20261211    clang-22
i386           randconfig-2002-20261211    clang-22
i386           randconfig-2003-20261211    clang-22
i386           randconfig-2004-20261211    clang-22
i386           randconfig-2005-20261211    clang-22
i386           randconfig-2006-20261211    gcc-14
i386           randconfig-2007-20261211    gcc-14
i386           randconfig-2008-20261211    gcc-14
i386           randconfig-2009-20261211    gcc-14
i386           randconfig-2010-20261211    gcc-14
i386           randconfig-2011-20261211    gcc-14
i386           randconfig-2012-20261211    gcc-14
i386           randconfig-2100-20261211    clang-22   cocci
i386           randconfig-2100-20261211    clang-23   cocci
i386           randconfig-2101-20261211    clang-22   cocci
i386           randconfig-2101-20261211    clang-23   cocci
i386           randconfig-2102-20261211    clang-22   cocci
i386           randconfig-2102-20261211    clang-23   cocci
i386           randconfig-2103-20261211    clang-22   cocci
i386           randconfig-2103-20261211    clang-23   cocci
i386           randconfig-2104-20261211    clang-22   cocci
i386           randconfig-2104-20261211    clang-23   cocci
i386           randconfig-2105-20261211    clang-22   cocci
i386           randconfig-2105-20261211    clang-23   cocci
i386           randconfig-2200-20261211    clang-22   smatch
i386           randconfig-2300-20261211    gcc-14     sparse
i386           randconfig-2301-20261211    gcc-14     sparse
i386           randconfig-2302-20261211    gcc-14     sparse
i386          randconfig-r2100-20261211    clang-24   cocci
i386          randconfig-r2101-20261211    clang-17   cocci
i386          randconfig-r2102-20261211    gcc-10.5.0 cocci
i386          randconfig-r2106-20261211    clang-22   cocci
i386          randconfig-r2107-20261211    clang-17   cocci
i386          randconfig-r2107-20261211    gcc-15.3.0 cocci
i386          randconfig-r2108-20261211    gcc-8.5.0  cocci
i386          randconfig-r2304-20261211    gcc-14     sparse
i386          randconfig-r2305-20261211    clang-24   sparse
i386          randconfig-r2305-20261211    gcc-12.5.0 sparse
i386          randconfig-r2307-20261211    gcc-10.5.0 sparse
i386          randconfig-r2310-20261211    gcc-16.2.0 sparse
i386          randconfig-r2311-20261211    clang-17   sparse
i386          randconfig-r2311-20261211    gcc-16.2.0 sparse
loongarch                  allmodconfig    clang-24
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-24
loongarch          loongson64_defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261211    gcc-9.5.0
loongarch      randconfig-2001-20261211    gcc-9.5.0
loongarch      randconfig-2002-20261211    clang-24
loongarch      randconfig-2003-20261211    clang-24
loongarch      randconfig-2200-20261211    clang-21   smatch
loongarch     randconfig-r2100-20261211    clang-24   cocci
loongarch     randconfig-r2101-20261211    clang-24   cocci
loongarch     randconfig-r2102-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2104-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2106-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2106-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch     randconfig-r2110-20261211    clang-22   cocci
loongarch     randconfig-r2300-20261211    gcc-16.2.0 sparse
loongarch     randconfig-r2306-20261211    gcc-16.2.0 sparse
loongarch     randconfig-r2307-20261211    gcc-14.4.0 sparse
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                       allyesconfig    gcc-16.2.0
m68k                    atari_defconfig    gcc-16.2.0
m68k                          defconfig    clang-24
m68k                 m5235evb_defconfig    clang-17
m68k                  m5272c3_defconfig    clang-17
m68k                 m5275evb_defconfig    gcc-16.2.0
m68k                m54418evb_defconfig    clang-17
m68k                m54418evb_defconfig    clang-24
m68k                  mvme147_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261211    gcc-8.5.0
m68k           randconfig-2001-20261211    gcc-8.5.0
m68k           randconfig-2200-20261211    gcc-16.2.0 smatch
m68k          randconfig-r2100-20261211    gcc-16.2.0 cocci
m68k          randconfig-r2105-20261211    gcc-15.3.0 cocci
m68k          randconfig-r2109-20261211    gcc-15.3.0 cocci
m68k          randconfig-r2110-20261211    gcc-8.5.0  cocci
m68k          randconfig-r2305-20261211    gcc-16.2.0 sparse
m68k          randconfig-r2307-20261211    gcc-16.2.0 sparse
m68k          randconfig-r2311-20261211    gcc-8.5.0  sparse
microblaze                 alldefconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    clang-24
microblaze     randconfig-2000-20261211    gcc-8.5.0
microblaze     randconfig-2001-20261211    gcc-8.5.0
microblaze     randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze    randconfig-r2102-20261211    clang-17   cocci
microblaze    randconfig-r2104-20261211    gcc-15.3.0 cocci
microblaze    randconfig-r2106-20261211    gcc-10.5.0 cocci
microblaze    randconfig-r2109-20261211    clang-17   cocci
microblaze    randconfig-r2109-20261211    gcc-8.5.0  cocci
microblaze    randconfig-r2110-20261211    gcc-8.5.0  cocci
microblaze    randconfig-r2111-20261211    clang-22   cocci
microblaze    randconfig-r2308-20261211    clang-24   sparse
microblaze    randconfig-r2310-20261211    gcc-14.4.0 sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips            cavium_octeon_defconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    clang-20
mips               cu1000-neo_defconfig    gcc-16.2.0
mips                   db1xxx_defconfig    gcc-16.2.0
mips            decstation_64_defconfig    gcc-16.2.0
mips               decstation_defconfig    gcc-16.2.0
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    clang-20
mips                     gcw0_defconfig    gcc-16.2.0
mips                     ip28_defconfig    gcc-16.2.0
mips                     ip32_defconfig    clang-17
mips                     ip32_defconfig    gcc-16.2.0
mips                malta_kvm_defconfig    gcc-16.2.0
mips          malta_qemu_32r6_defconfig    gcc-16.2.0
mips                maltasmvp_defconfig    gcc-16.2.0
mips            maltasmvp_eva_defconfig    gcc-16.2.0
mips                  qi_lb60_defconfig    gcc-16.2.0
mips           randconfig-2000-20261211    gcc-15.3.0
mips           randconfig-2001-20261211    gcc-15.3.0
mips           randconfig-2002-20261211    gcc-15.3.0
mips           randconfig-2200-20261211    clang-18   smatch
mips           randconfig-2200-20261211    clang-24   smatch
mips          randconfig-r2100-20261211    gcc-8.5.0  cocci
mips          randconfig-r2105-20261211    clang-17   cocci
mips          randconfig-r2105-20261211    clang-24   cocci
mips          randconfig-r2110-20261211    gcc-10.5.0 cocci
mips          randconfig-r2111-20261211    gcc-16.2.0 cocci
mips          randconfig-r2303-20261211    gcc-14     sparse
mips          randconfig-r2307-20261211    gcc-8.5.0  sparse
mips          randconfig-r2309-20261211    gcc-10.5.0 sparse
mips          randconfig-r2311-20261211    gcc-16.2.0 sparse
mips                  vocore2_defconfig    clang-20
mips                     xway_defconfig    clang-17
nios2                      allmodconfig    clang-20
nios2                       allnoconfig    clang-19
nios2                       allnoconfig    clang-24
nios2                         defconfig    clang-24
nios2          randconfig-2000-20261211    gcc-9.5.0
nios2          randconfig-2001-20261211    gcc-9.5.0
nios2          randconfig-2002-20261211    clang-24
nios2          randconfig-2003-20261211    clang-24
nios2          randconfig-2200-20261211    gcc-8.5.0  smatch
nios2         randconfig-r2104-20261211    clang-24   cocci
nios2         randconfig-r2108-20261211    gcc-10.5.0 cocci
nios2         randconfig-r2109-20261211    gcc-8.5.0  cocci
nios2         randconfig-r2111-20261211    gcc-15.3.0 cocci
nios2         randconfig-r2300-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2301-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2307-20261211    gcc-16.2.0 sparse
openrisc                   allmodconfig    clang-20
openrisc                    allnoconfig    clang-19
openrisc                    allnoconfig    clang-24
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261211    gcc-15.3.0
openrisc       randconfig-2002-20261211    gcc-15.3.0
openrisc       randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc      randconfig-r2100-20261211    gcc-9.5.0  cocci
openrisc      randconfig-r2101-20261211    clang-24   cocci
openrisc      randconfig-r2101-20261211    gcc-10.5.0 cocci
openrisc      randconfig-r2101-20261211    gcc-15.3.0 cocci
openrisc      randconfig-r2102-20261211    gcc-9.5.0  cocci
openrisc      randconfig-r2103-20261211    gcc-8.5.0  cocci
openrisc      randconfig-r2107-20261211    clang-22   cocci
openrisc      randconfig-r2107-20261211    gcc-8.5.0  cocci
openrisc      randconfig-r2108-20261211    gcc-16.2.0 cocci
openrisc      randconfig-r2306-20261211    gcc-16.2.0 sparse
openrisc      randconfig-r2306-20261211    gcc-8.5.0  sparse
openrisc      randconfig-r2311-20261211    clang-24   sparse
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    clang-19
parisc                      allnoconfig    clang-24
parisc                     allyesconfig    clang-17
parisc                     allyesconfig    gcc-16.2.0
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261211    gcc-9.5.0
parisc         randconfig-2001-20261211    gcc-9.5.0
parisc         randconfig-2002-20261211    gcc-10.5.0
parisc         randconfig-2003-20261211    gcc-10.5.0
parisc         randconfig-2200-20261211    gcc-15.3.0 smatch
parisc        randconfig-r2100-20261211    gcc-15.3.0 cocci
parisc        randconfig-r2101-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2104-20261211    clang-24   cocci
parisc        randconfig-r2104-20261211    gcc-10.5.0 cocci
parisc        randconfig-r2105-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2107-20261211    gcc-16.2.0 cocci
parisc        randconfig-r2108-20261211    gcc-8.5.0  cocci
parisc        randconfig-r2110-20261211    gcc-8.5.0  cocci
parisc        randconfig-r2111-20261211    gcc-8.5.0  cocci
parisc        randconfig-r2304-20261211    gcc-16.2.0 sparse
parisc        randconfig-r2304-20261211    gcc-8.5.0  sparse
parisc        randconfig-r2306-20261211    gcc-14.4.0 sparse
parisc64                      defconfig    clang-24
powerpc              adder875_defconfig    clang-24
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    clang-19
powerpc                     allnoconfig    clang-24
powerpc              amigaone_defconfig    gcc-16.2.0
powerpc                bamboo_defconfig    gcc-16.2.0
powerpc             bluestone_defconfig    gcc-16.2.0
powerpc                 ebony_defconfig    clang-24
powerpc             motionpro_defconfig    gcc-16.2.0
powerpc               mpc5200_defconfig    clang-17
powerpc           mpc8315_rdb_defconfig    gcc-16.2.0
powerpc           mpc834x_itx_defconfig    clang-24
powerpc           mpc837x_rdb_defconfig    gcc-16.2.0
powerpc            mpc866_ads_defconfig    gcc-16.2.0
powerpc            mpc885_ads_defconfig    clang-24
powerpc               ppa8548_defconfig    clang-24
powerpc               ppa8548_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261211    gcc-16.2.0
powerpc        randconfig-2001-20261211    gcc-16.2.0
powerpc        randconfig-2002-20261211    gcc-16.2.0
powerpc        randconfig-2003-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261211    gcc-10.5.0
powerpc        randconfig-2200-20261211    clang-17   smatch
powerpc        randconfig-2200-20261211    clang-24   smatch
powerpc       randconfig-r2101-20261211    clang-24   cocci
powerpc       randconfig-r2101-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc       randconfig-r2108-20261211    gcc-15.3.0 cocci
powerpc       randconfig-r2108-20261211    gcc-16.2.0 cocci
powerpc       randconfig-r2108-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2111-20261211    clang-17   cocci
powerpc       randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2304-20261211    gcc-12.5.0 sparse
powerpc       randconfig-r2306-20261211    gcc-10.5.0 sparse
powerpc       randconfig-r2308-20261211    gcc-10.5.0 sparse
powerpc       randconfig-r2309-20261211    gcc-16.2.0 sparse
powerpc       randconfig-r2309-20261211    gcc-8.5.0  sparse
powerpc               redwood_defconfig    gcc-16.2.0
powerpc               tqm8540_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    clang-24
powerpc           xes_mpc85xx_defconfig    clang-20
powerpc64      randconfig-2000-20261211    gcc-16.2.0
powerpc64      randconfig-2001-20261211    gcc-16.2.0
powerpc64      randconfig-2002-20261211    gcc-16.2.0
powerpc64      randconfig-2003-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261211    gcc-10.5.0
powerpc64      randconfig-2200-20261211    clang-24   smatch
powerpc64     randconfig-r2103-20261211    clang-24   cocci
powerpc64     randconfig-r2105-20261211    gcc-8.5.0  cocci
powerpc64     randconfig-r2109-20261211    gcc-16.2.0 cocci
powerpc64     randconfig-r2110-20261211    clang-17   cocci
powerpc64     randconfig-r2110-20261211    gcc-16.2.0 cocci
powerpc64     randconfig-r2300-20261211    gcc-14     sparse
powerpc64     randconfig-r2303-20261211    gcc-8.5.0  sparse
riscv                      allmodconfig    clang-24
riscv                       allnoconfig    clang-19
riscv                       allnoconfig    clang-24
riscv                      allyesconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv              nommu_k210_defconfig    clang-24
riscv          randconfig-2000-20261211    clang-24
riscv          randconfig-2001-20261211    clang-24
riscv          randconfig-2002-20261211    clang-24
riscv          randconfig-2003-20261211    clang-24
riscv          randconfig-2004-20261211    clang-24
riscv          randconfig-2005-20261211    clang-24
riscv          randconfig-2006-20261211    clang-24
riscv          randconfig-2007-20261211    clang-24
riscv          randconfig-2200-20261211    gcc-12.5.0 smatch
riscv         randconfig-r2100-20261211    clang-17   cocci
riscv         randconfig-r2103-20261211    gcc-10.5.0 cocci
riscv         randconfig-r2104-20261211    clang-17   cocci
riscv         randconfig-r2106-20261211    gcc-8.5.0  cocci
riscv         randconfig-r2111-20261211    gcc-8.5.0  cocci
riscv         randconfig-r2301-20261211    gcc-13.5.0 sparse
riscv         randconfig-r2305-20261211    gcc-13.5.0 sparse
riscv         randconfig-r2305-20261211    gcc-8.5.0  sparse
riscv         randconfig-r2306-20261211    clang-17   sparse
s390                       allmodconfig    clang-17
s390                        allnoconfig    clang-19
s390                        allnoconfig    clang-24
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261211    gcc-14.4.0
s390           randconfig-2001-20261211    gcc-14.4.0
s390           randconfig-2002-20261211    gcc-14.4.0
s390           randconfig-2003-20261211    gcc-14.4.0
s390           randconfig-2004-20261211    gcc-14.4.0
s390           randconfig-2005-20261211    gcc-14.4.0
s390           randconfig-2006-20261211    clang-24
s390           randconfig-2007-20261211    clang-24
s390           randconfig-2200-20261211    gcc-8.5.0  smatch
s390          randconfig-r2103-20261211    gcc-16.2.0 cocci
s390          randconfig-r2300-20261211    gcc-8.5.0  sparse
s390          randconfig-r2302-20261211    gcc-14     sparse
s390          randconfig-r2303-20261211    gcc-8.5.0  sparse
s390          randconfig-r2308-20261211    gcc-16.2.0 sparse
s390          randconfig-r2309-20261211    gcc-16.2.0 sparse
s390          randconfig-r2310-20261211    gcc-8.5.0  sparse
s390          randconfig-r2311-20261211    gcc-9.5.0  sparse
sh                         allmodconfig    gcc-16.2.0
sh                          allnoconfig    clang-19
sh                          allnoconfig    clang-24
sh                         allyesconfig    clang-17
sh                         allyesconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh          ecovec24-romimage_defconfig    clang-20
sh                  edosk7705_defconfig    gcc-16.2.0
sh                       espt_defconfig    gcc-16.2.0
sh                      hp6xx_defconfig    gcc-16.2.0
sh                         j2_defconfig    gcc-16.2.0
sh                    lboxre2_defconfig    gcc-16.2.0
sh                      migor_defconfig    clang-24
sh                      migor_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-17
sh                    r7785rp_defconfig    clang-20
sh             randconfig-2000-20261211    gcc-16.2.0
sh             randconfig-2001-20261211    gcc-16.2.0
sh             randconfig-2002-20261211    gcc-16.2.0
sh             randconfig-2003-20261211    gcc-16.2.0
sh             randconfig-2004-20261211    gcc-16.2.0
sh             randconfig-2005-20261211    gcc-16.2.0
sh             randconfig-2006-20261211    clang-24
sh             randconfig-2007-20261211    clang-24
sh             randconfig-2200-20261211    gcc-13.5.0 smatch
sh            randconfig-r2101-20261211    gcc-8.5.0  cocci
sh            randconfig-r2103-20261211    gcc-9.5.0  cocci
sh            randconfig-r2105-20261211    gcc-8.5.0  cocci
sh            randconfig-r2106-20261211    gcc-8.5.0  cocci
sh            randconfig-r2107-20261211    gcc-8.5.0  cocci
sh            randconfig-r2108-20261211    gcc-8.5.0  cocci
sh            randconfig-r2300-20261211    gcc-13.5.0 sparse
sh            randconfig-r2303-20261211    gcc-11.5.0 sparse
sh            randconfig-r2303-20261211    gcc-13.5.0 sparse
sh            randconfig-r2304-20261211    clang-24   sparse
sh            randconfig-r2310-20261211    gcc-10.5.0 sparse
sh            randconfig-r2311-20261211    gcc-16.2.0 sparse
sh                    rsk7264_defconfig    clang-24
sh             rts7751r2dplus_defconfig    clang-24
sh                    sdk7780_defconfig    gcc-16.2.0
sh                     se7721_defconfig    gcc-16.2.0
sh             secureedge5410_defconfig    clang-24
sh                       sh03_defconfig    clang-20
sh                        ul2_defconfig    gcc-16.2.0
sparc                       allnoconfig    clang-19
sparc                       allnoconfig    clang-24
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261211    clang-24
sparc          randconfig-2001-20261211    clang-24
sparc          randconfig-2002-20261211    clang-18
sparc          randconfig-2002-20261211    clang-24
sparc          randconfig-2003-20261211    clang-18
sparc          randconfig-2003-20261211    clang-24
sparc          randconfig-2200-20261211    gcc-13.5.0 smatch
sparc         randconfig-r2101-20261211    gcc-9.5.0  cocci
sparc         randconfig-r2102-20261211    gcc-16.2.0 cocci
sparc         randconfig-r2103-20261211    clang-17   cocci
sparc         randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc         randconfig-r2107-20261211    gcc-10.5.0 cocci
sparc         randconfig-r2110-20261211    gcc-16.2.0 cocci
sparc         randconfig-r2301-20261211    gcc-14     sparse
sparc         randconfig-r2302-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2303-20261211    clang-24   sparse
sparc         randconfig-r2304-20261211    gcc-8.5.0  sparse
sparc         randconfig-r2305-20261211    gcc-11.5.0 sparse
sparc         randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc         randconfig-r2310-20261211    clang-24   sparse
sparc         randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2310-20261211    gcc-9.5.0  sparse
sparc         randconfig-r2311-20261211    gcc-8.5.0  sparse
sparc                 sparc32_defconfig    gcc-16.2.0
sparc                 sparc64_defconfig    gcc-16.2.0
sparc64                    allmodconfig    clang-20
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261211    clang-24
sparc64        randconfig-2001-20261211    clang-24
sparc64        randconfig-2002-20261211    clang-18
sparc64        randconfig-2002-20261211    clang-24
sparc64        randconfig-2003-20261211    clang-18
sparc64        randconfig-2003-20261211    clang-24
sparc64        randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64       randconfig-r2103-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2105-20261211    clang-24   cocci
sparc64       randconfig-r2106-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2108-20261211    clang-17   cocci
sparc64       randconfig-r2300-20261211    clang-24   sparse
sparc64       randconfig-r2308-20261211    gcc-10.5.0 sparse
sparc64       randconfig-r2309-20261211    gcc-10.5.0 sparse
sparc64       randconfig-r2309-20261211    gcc-16.2.0 sparse
um                         alldefconfig    clang-20
um                         allmodconfig    clang-17
um                          allnoconfig    clang-19
um                          allnoconfig    clang-24
um                         allyesconfig    gcc-16.2.0
um                            defconfig    gcc-14
um                       i386_defconfig    clang-24
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261211    clang-24
um             randconfig-2001-20261211    clang-24
um             randconfig-2002-20261211    clang-18
um             randconfig-2002-20261211    clang-24
um             randconfig-2003-20261211    clang-18
um             randconfig-2003-20261211    clang-24
um             randconfig-2200-20261211    gcc-14     smatch
um            randconfig-r2102-20261211    clang-24   cocci
um            randconfig-r2108-20261211    clang-22   cocci
um            randconfig-r2110-20261211    gcc-8.5.0  cocci
um            randconfig-r2111-20261211    gcc-16.2.0 cocci
um            randconfig-r2301-20261211    clang-24   sparse
um            randconfig-r2307-20261211    clang-24   sparse
um            randconfig-r2308-20261211    gcc-8.5.0  sparse
um            randconfig-r2309-20261211    clang-24   sparse
um                     x86_64_defconfig    gcc-14
x86_64                      allnoconfig    clang-19
x86_64                      allnoconfig    clang-24
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-22
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261211    gcc-14
x86_64         randconfig-2001-20261211    gcc-14
x86_64         randconfig-2002-20261211    gcc-14
x86_64         randconfig-2003-20261211    gcc-14
x86_64         randconfig-2004-20261211    gcc-14
x86_64         randconfig-2005-20261211    gcc-14
x86_64         randconfig-2006-20261211    clang-22
x86_64         randconfig-2006-20261211    clang-23
x86_64         randconfig-2007-20261211    clang-22
x86_64         randconfig-2007-20261211    clang-23
x86_64         randconfig-2008-20261211    clang-22
x86_64         randconfig-2008-20261211    clang-23
x86_64         randconfig-2009-20261211    clang-22
x86_64         randconfig-2009-20261211    clang-23
x86_64         randconfig-2010-20261211    clang-22
x86_64         randconfig-2010-20261211    clang-23
x86_64         randconfig-2011-20261211    clang-22
x86_64         randconfig-2011-20261211    clang-23
x86_64         randconfig-2100-20261211    gcc-14     cocci
x86_64         randconfig-2101-20261211    gcc-14     cocci
x86_64         randconfig-2102-20261211    gcc-14     cocci
x86_64         randconfig-2103-20261211    gcc-14     cocci
x86_64         randconfig-2104-20261211    gcc-14     cocci
x86_64         randconfig-2105-20261211    gcc-14     cocci
x86_64         randconfig-2200-20261211    gcc-14     smatch
x86_64         randconfig-2300-20261211    gcc-14     sparse
x86_64         randconfig-2301-20261211    gcc-14     sparse
x86_64         randconfig-2302-20261211    gcc-14     sparse
x86_64        randconfig-r2103-20261211    clang-24   cocci
x86_64        randconfig-r2104-20261211    gcc-8.5.0  cocci
x86_64        randconfig-r2104-20261211    gcc-9.5.0  cocci
x86_64        randconfig-r2301-20261211    gcc-14     sparse
x86_64        randconfig-r2301-20261211    gcc-16.2.0 sparse
x86_64        randconfig-r2302-20261211    gcc-16.2.0 sparse
x86_64        randconfig-r2304-20261211    gcc-14     sparse
x86_64        randconfig-r2308-20261211    gcc-16.2.0 sparse
x86_64        randconfig-r2311-20261211    gcc-10.5.0 sparse
x86_64        randconfig-r2311-20261211    gcc-14.4.0 sparse
x86_64                         rhel-9.4    clang-22
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-22
x86_64                     rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-bpf    gcc-14
x86_64                    rhel-9.4-func    clang-22
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-22
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-kunit    gcc-14
x86_64                     rhel-9.4-ltp    clang-22
x86_64                     rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-ltp    gcc-14
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-23
xtensa                      allnoconfig    clang-19
xtensa                      allnoconfig    clang-24
xtensa                     allyesconfig    clang-20
xtensa            cadence_csp_defconfig    clang-24
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261211    gcc-11.5.0
xtensa         randconfig-2001-20261211    gcc-11.5.0
xtensa         randconfig-2002-20261211    clang-18
xtensa         randconfig-2002-20261211    clang-24
xtensa         randconfig-2003-20261211    clang-18
xtensa         randconfig-2003-20261211    clang-24
xtensa         randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa        randconfig-r2103-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2106-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2107-20261211    gcc-16.2.0 cocci
xtensa        randconfig-r2109-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2110-20261211    gcc-15.3.0 cocci
xtensa        randconfig-r2111-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2304-20261211    gcc-16.2.0 sparse
xtensa        randconfig-r2306-20261211    clang-24   sparse
xtensa        randconfig-r2307-20261211    gcc-9.5.0  sparse
xtensa        randconfig-r2308-20261211    clang-17   sparse
xtensa        randconfig-r2308-20261211    gcc-14.4.0 sparse
xtensa        randconfig-r2310-20261211    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
