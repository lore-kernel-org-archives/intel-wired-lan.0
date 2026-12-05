Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A5B606A322
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Hl3xUsTb;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WooeisjJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8AA081092;
	Sat,  5 Dec 2026 19:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lmwipj0hgb1a; Sat,  5 Dec 2026 19:44:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D24D81094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796499882;
	b=T4RFoGavT3vpbugfiiLTjDYRUz9UffNoeqSr8hfMYz3voo0JHePGX0wfavsdFZ8qhr2v
	 OKXIqRjos5mh1kMr3ujwpDi4TFK2ezF0o+uiFlcyX3q22mi6O/nqsckAbl1gy0F91JWq/
	 qpPrkrouVOt7tDpt8rDYsjBkrCNS5OCIgYY1QLP42jHXYE/8zIAqUNpIF9Qkbre4aim/Q
	 aXoVwNgJAhRwKVK8m4JVL5Q5StxDz1BTLlC5JrblnitiHLJhAX5SqHOVwJ79GHT1kR+g5
	 rnmLiam6mjwjiC61ziFJSxwphxM5MDgofSpzw9UhuRs/xKxBJ/NkC73H+zYydUbW/aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796499882;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=DCcttW7HtBvD7Tli9tFeAJ8wHqVCDE5CfYtN6WH4PK4=;
	b=adYkLWWQ6vu7zOwMi45bokrdElDal7vHTEYuyp3cGwp4VJBGO/iySMxQ4pNVJ3AK+ljO
	 Js7zmXwMACtCIOwA+w3ppb6NdM2VcoNxtU3Rh+O8UOT7caR65SMfK16LuntIlALG3W8UI
	 Zi7iH8LofRZ5B6hwW7CgtLq35xxlx0Cu6bvbctbY6lL8nUlwU8gF/Hp98QvJlpU9yUThJ
	 frBEb3+jk4eJ6GMPS4C/6cSQw0axCrxp7C5oYOsT9eq9qhgOyveWgDd5mlfFBoJ71BQ4y
	 F0O/borSj0JMspM9jYBazCazJNDmkPAC9PwbZ/cfprtt5f1TEuy9jL90/8zoLL2w/cQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796499882;
	bh=DCcttW7HtBvD7Tli9tFeAJ8wHqVCDE5CfYtN6WH4PK4=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Hl3xUsTbu3OH9vJ8ph6m3sZ1url0gGmHZCf8AiebuwTzwzS5np39K8CyDDO1ukwbq
	 aloi4Bzy7C2VNmGOUUuVDaI122dUrWB2f9kucu54NXltMa0b8FLfIkKKWhLTcn8Yv7
	 t1CD34GgCAHRnpkq1JvjVuzz71fF8osQmVhix7bBS0R3EF5ml91Ol9+n4zaP7kxwjC
	 jWIf6pOwmjRfIjJhd8y6UwMmqpZpQzUDeI/7LaysaUODnSyfA9z0+5xBOdlTxMhXRg
	 F3zrqPQINKjPtSRol7u3bir/F64G4BbKfCmk69l09wXtCZSLCtMbKHqSvulMc6+SG3
	 yJNdG+BV2ESAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D24D81094;
	Sat,  5 Dec 2026 19:44:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 686FE2C7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5A2AB605F5
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G3xIzZcNS-A4 for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 19:44:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A1E5605EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=WooeisjJ
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4A1E5605EA
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 19:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796499878; x=1828035878; h=date:from:to:subject:message-id;
 bh=DCcttW7HtBvD7Tli9tFeAJ8wHqVCDE5CfYtN6WH4PK4=;
 b=WooeisjJCB/YNNZYRmPQmZwAa0WlX27hbT/IW88fj/KYom4OJyaBpvpr
 Yr4hq7PtrR6ha2MOPg0kzVQTW1ca0QL8PtksDEe/Xz0pweAGM0fevs9bv
 frVoIsXKW1TPuXlVhRXuoK9aLN3nXs3q58kc7jLJYuOmSmSF4f7vRce3a
 OfkFbpr8gcAwa7tCqE+3xXlh0IphXCZTBE8tbTRQL9BlponGgQxOF78GC
 fhdkBrheEFM1r19hQIcEPueSwJy+Mgtn0iXtuTH7OTyRcxkMDwTYf4vSs
 QTkgc/PA831L5IS2sHPu7xZgwAkQp81E6uraoQp22xg8VCCqvuFl7cstg Q==;
X-CSE-ConnectionGUID: w2VFGA7aQGiVAQmKWWoU2w==
X-CSE-MsgGUID: GDoGPX0vTE+eHPyD/GfMhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5359014"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5359014"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 11:44:37 -0800
X-CSE-ConnectionGUID: goE/O9iPQoi4KCIpS4TNzA==
X-CSE-MsgGUID: 1nD7BpW5Q7K+9J+kRQLlcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14237326"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 11:44:36 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZvgP-00000001mq9-34OY;
 Sat, 05 Dec 2026 19:44:33 +0000
Date: Sun, 06 Dec 2026 03:43:44 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:main] BUILD SUCCESS
 d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
Message-ID: <20261206034344.w5KCmyDo-lkp@intel.com>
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
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git main
branch HEAD: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d  net: pktgen: hold if_lock across pktgen_find_dev() in __pktgen_NN_threads()

elapsed time: 791m

configs tested: 512
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2101-20261205    gcc-15.3.0 cocci
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261205    clang-22   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2305-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261204    clang-17   sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261205    gcc-12.5.0 cocci
arm                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2306-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2310-20261205    gcc-16.2.0 sparse
arm                          s3c6400_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2100-20261205    clang-22   cocci
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2105-20261204    clang-24   cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2110-20261204    gcc-10.5.0 cocci
arm64                randconfig-r2300-20261205    clang-22   sparse
arm64                randconfig-r2302-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2303-20261205    clang-22   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2103-20261205    clang-22   cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2311-20261205    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2306-20261204    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2101-20261205    clang-22   cocci
i386                 randconfig-r2106-20261205    gcc-12.5.0 cocci
i386                 randconfig-r2305-20261205    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2104-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261205    gcc-15.3.0 cocci
loongarch            randconfig-r2301-20261205    clang-22   sparse
loongarch            randconfig-r2306-20261205    gcc-10.5.0 sparse
loongarch            randconfig-r2309-20261205    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5282evb_defconfig    gcc-16.2.0
m68k                          nettel_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2104-20261205    clang-22   cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261205    gcc-12.5.0 cocci
m68k                 randconfig-r2301-20261205    gcc-8.5.0  sparse
m68k                 randconfig-r2303-20261205    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    clang-24   cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           eyeq6_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2103-20261204    clang-24   cocci
mips                 randconfig-r2106-20261204    gcc-10.5.0 cocci
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261205    gcc-15.3.0 cocci
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2302-20261205    clang-22   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2102-20261204    clang-24   cocci
parisc               randconfig-r2107-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2102-20261205    clang-22   cocci
powerpc              randconfig-r2106-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2109-20261205    gcc-12.5.0 cocci
powerpc              randconfig-r2307-20261205    gcc-10.5.0 sparse
powerpc              randconfig-r2308-20261204    clang-22   sparse
powerpc              randconfig-r2311-20261204    clang-22   sparse
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2103-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2308-20261205    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2101-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2111-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2301-20261204    gcc-16.2.0 sparse
riscv                randconfig-r2307-20261205    gcc-16.2.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2100-20261205    gcc-15.3.0 cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2111-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2309-20261205    gcc-10.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                              espt_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                   randconfig-r2107-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2110-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2311-20261205    gcc-10.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2102-20261205    gcc-15.3.0 cocci
sparc                randconfig-r2105-20261204    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261205    clang-22   cocci
sparc                randconfig-r2108-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261205    gcc-10.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2100-20261204    clang-24   cocci
sparc64              randconfig-r2104-20261204    clang-24   cocci
sparc64              randconfig-r2104-20261205    gcc-15.3.0 cocci
sparc64              randconfig-r2106-20261205    gcc-10.5.0 cocci
sparc64              randconfig-r2108-20261204    gcc-16.2.0 cocci
sparc64              randconfig-r2302-20261205    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261204    clang-21   smatch
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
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
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2100-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2110-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2300-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2304-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261204    clang-22   sparse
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
xtensa                            alldefconfig    gcc-16.2.0
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2111-20261205    gcc-10.5.0 cocci
xtensa               randconfig-r2300-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261205    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
