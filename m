Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8985606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 20:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e6+mcyz6;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EZgJNn3d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4E5B60640;
	Sat,  5 Dec 2026 20:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWHSqKY4wZ5E; Sat,  5 Dec 2026 20:00:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B79366064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796500844;
	b=juG16aw+x/KmHt47x5wWW/qwQMgsLG28WiqhjtKyVWba0Np+wRzKs0npOCTC/rLVthzY
	 9IdVREggH9BRg19dGkoqqvyJTaYNHDzpN/sYoB+nKipRASWo0GStyFf2oicDJsg4IrPoY
	 hAzPUHtxyog0Mi2bY3wMdHId2PEmCxCqJOpzFNdNfAlYUWjJZYn9pfjWI2W05EppNlTbA
	 9y2obIDVC2Fcq0fFFWd9u+fA1N0QilCmQvWTFAQ7Q+YNKZlQVupOxnPbkFOn+QNogkX5K
	 5cjNLY699PC/r4ZZgjckSERGGSMQ1I57orPnhESNZyPzpAvcMAPb/RMjDZ6826CjsgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796500844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+mceQALxnSrQXZekzzR4Bi7R9CA8b7dpTYySeEVGOfg=;
	b=L9fZcWnAcxpETO4SLNyh/XdWLsczFxMLlDCCGrv7L6H6QFftuMxPEk+TnT1pNpBYDYsE
	 4joRoIUg6iXfYYkSIGmIlgLb/bsUUnobb/5/BSsOV3r20HqGKIXIDjUpwBG7bpY57OhHD
	 F+ePhHV7n5ytU9k02gT1cQdNhBQJlPKYR0qsTsxWzqDss4SFdeRbCpWRupZd3JbML+3t7
	 yNTThu3EGuZhx7tZkEbNEvaV8di9OtT6GXbETHZxL1qLJ1CgzfJgwaCrl3QlBn/M7gPMq
	 6WjfBNKnmuuNHISGTAMalbO58qUNjCW5nzZISsFB1ljTa1VPT2cQA+JrdDZFWVOSc3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796500844;
	bh=+mceQALxnSrQXZekzzR4Bi7R9CA8b7dpTYySeEVGOfg=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=e6+mcyz6BvMJ0SzYGovnRReOepNVmjk7JhXJrmYstXVMyC4dNG+roL0OCBHmjxWUM
	 TNS8wT+IeVZZ+DKUA5NQ/0eH3wmFe3/4uNew2DtHqjMsXoKmpzpKufLwR1+8IZ/djp
	 yRIRNCdH8MqMiJOoHQzr6LHBPeA5i50nQZ9LehzNBNUmlW1MAsEDAMD1fdc/sSVoUD
	 hkz846Q8/in6QQTrVGBCgpLe5jPQm8IppQJ14SzoJ1Dnz8Ldf+YNMNmfQSotsSSptW
	 88TlKftLA6ml+0OHXO5FULDF15g9CpohNm98ZmdrIhnlYyIYWh7lBw1AXqoBPKVzJz
	 U8jwM+jDjP+kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B79366064E;
	Sat,  5 Dec 2026 20:00:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8E2FA35
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 20:00:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CAE5F4064A
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 20:00:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W2GqHDztaouy for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 20:00:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C8AC040626
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=EZgJNn3d
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C8AC040626
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 20:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796500841; x=1828036841; h=date:from:to:subject:message-id;
 bh=+mceQALxnSrQXZekzzR4Bi7R9CA8b7dpTYySeEVGOfg=;
 b=EZgJNn3dpkq/6kIb2mtn2yTeY94PrspXV6EzgFT9zg094P4DMBo5aYmB
 /OTd2sDdjw8iNJWb9+8kaopqaRfuTIz6StnoVuDgPSuIrOxEZapTYZoDB
 +Uvxc16QJ7fJpu3PmjBuHm31Fug7+erR6fIQJQiIj0gQbw3FXGuIBuplp
 53peQGcjB6c9TGE9MK0DKqk4pNFzQ6G3oY+goNMpLebLplbSp7D0Y89oq
 uV3iBs805tFsYwSs1MbfSc1hPdJ8p7Ii7tb5UKBDZa/vAPUPYlpf8uYp2
 8fAp9GE/mvluRNivJl8vL7X/nnZQoQN3zc3D05alu4H00JsviK3qQhBN2 Q==;
X-CSE-ConnectionGUID: ERHcWN3+Q9SxdmYzrxLUWQ==
X-CSE-MsgGUID: T4Inl7nOTVaLAAykMiPQbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5363752"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5363752"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 05 Dec 2026 12:00:40 -0800
X-CSE-ConnectionGUID: Q4UGOkZEQNe7RSJ3FLTUiQ==
X-CSE-MsgGUID: AcGQJ5e7RdO6rU7S5b5mvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14832466"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa001.fm.intel.com with ESMTP; 05 Dec 2026 12:00:38 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xZvvw-00000001muH-0GXA;
 Sat, 05 Dec 2026 20:00:36 +0000
Date: Sun, 06 Dec 2026 03:59:40 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-net-queue:200GbE] BUILD SUCCESS
 2d63b57b3d829555ae8f91c97364069d4a5d067a
Message-ID: <20261206035940.lH5PIXoI-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git 200GbE
branch HEAD: 2d63b57b3d829555ae8f91c97364069d4a5d067a  idpf: release PTP before freeing vports on the init task error path

elapsed time: 802m

configs tested: 604
configs skipped: 17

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
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2100-20261205    clang-22   cocci
alpha                randconfig-r2101-20261205    gcc-15.3.0 cocci
alpha                randconfig-r2103-20261205    gcc-14     cocci
alpha                randconfig-r2104-20261205    gcc-8.5.0  cocci
alpha                randconfig-r2111-20261205    gcc-13.5.0 cocci
alpha                randconfig-r2300-20261205    gcc-10.5.0 sparse
alpha                randconfig-r2302-20261205    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261205    clang-24   sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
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
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arc                  randconfig-r2100-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2102-20261205    gcc-14     cocci
arc                  randconfig-r2109-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2305-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2307-20261205    gcc-9.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                       integrator_defconfig    gcc-16.2.0
arm                           ixp4xx_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261205    gcc-14     cocci
arm                  randconfig-r2106-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261205    gcc-12.5.0 cocci
arm                  randconfig-r2303-20261205    clang-17   sparse
arm                  randconfig-r2303-20261205    gcc-8.5.0  sparse
arm                  randconfig-r2308-20261205    gcc-11.5.0 sparse
arm                  randconfig-r2311-20261205    gcc-11.5.0 sparse
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             alldefconfig    gcc-16.2.0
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
arm64                randconfig-r2100-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2101-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2102-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2103-20261205    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261205    gcc-11.5.0 cocci
arm64                randconfig-r2300-20261205    clang-20   sparse
arm64                randconfig-r2301-20261205    clang-17   sparse
arm64                randconfig-r2302-20261205    clang-17   sparse
arm64                randconfig-r2303-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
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
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2103-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2108-20261205    gcc-13.5.0 cocci
csky                 randconfig-r2111-20261204    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261205    gcc-11.5.0 cocci
csky                 randconfig-r2300-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2305-20261205    gcc-10.5.0 sparse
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
hexagon              randconfig-r2104-20261205    gcc-14     cocci
hexagon              randconfig-r2107-20261205    clang-22   cocci
hexagon              randconfig-r2109-20261205    clang-22   cocci
hexagon              randconfig-r2303-20261204    gcc-10.5.0 sparse
hexagon              randconfig-r2304-20261205    clang-17   sparse
hexagon              randconfig-r2305-20261205    clang-17   sparse
hexagon              randconfig-r2309-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2310-20261205    clang-24   sparse
hexagon              randconfig-r2311-20261205    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261205    gcc-13
i386        buildonly-randconfig-1001-20261205    gcc-13
i386        buildonly-randconfig-1002-20261205    gcc-13
i386        buildonly-randconfig-1003-20261205    gcc-13
i386        buildonly-randconfig-1004-20261205    gcc-13
i386        buildonly-randconfig-1005-20261205    gcc-13
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1006-20261205    gcc-14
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
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-16.2.0 cocci
i386                 randconfig-r2102-20261205    gcc-9.5.0  cocci
i386                 randconfig-r2103-20261205    clang-22   cocci
i386                 randconfig-r2105-20261205    gcc-8.5.0  cocci
i386                 randconfig-r2106-20261205    gcc-12.5.0 cocci
i386                 randconfig-r2108-20261205    gcc-11.5.0 cocci
i386                 randconfig-r2303-20261205    clang-17   sparse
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
loongarch            randconfig-r2105-20261205    gcc-15.3.0 cocci
loongarch            randconfig-r2108-20261205    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261205    gcc-10.5.0 cocci
loongarch            randconfig-r2300-20261205    clang-17   sparse
loongarch            randconfig-r2306-20261205    gcc-10.5.0 sparse
loongarch            randconfig-r2307-20261204    gcc-13.5.0 sparse
loongarch            randconfig-r2308-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2309-20261204    gcc-13.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                         m5407c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2101-20261205    clang-22   cocci
m68k                 randconfig-r2101-20261205    gcc-14     cocci
m68k                 randconfig-r2101-20261205    gcc-9.5.0  cocci
m68k                 randconfig-r2102-20261205    clang-22   cocci
m68k                 randconfig-r2106-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2111-20261205    gcc-12.5.0 cocci
m68k                 randconfig-r2301-20261205    gcc-8.5.0  sparse
m68k                 randconfig-r2302-20261205    clang-17   sparse
m68k                 randconfig-r2303-20261205    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2110-20261205    clang-22   cocci
microblaze           randconfig-r2301-20261205    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2101-20261205    gcc-8.5.0  cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2111-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2300-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2302-20261204    gcc-10.5.0 sparse
mips                 randconfig-r2302-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261205    gcc-10.5.0 sparse
mips                 randconfig-r2305-20261204    gcc-10.5.0 sparse
mips                 randconfig-r2306-20261205    gcc-9.5.0  sparse
mips                 randconfig-r2308-20261205    gcc-9.5.0  sparse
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
nios2                randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261205    gcc-11.5.0 cocci
nios2                randconfig-r2308-20261205    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261205    gcc-15.3.0 cocci
openrisc             randconfig-r2104-20261205    gcc-9.5.0  cocci
openrisc             randconfig-r2106-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2107-20261205    gcc-16.2.0 cocci
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
openrisc             randconfig-r2310-20261205    gcc-11.5.0 sparse
openrisc             randconfig-r2311-20261205    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2105-20261205    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2111-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2305-20261205    clang-17   sparse
parisc               randconfig-r2307-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2311-20261204    gcc-13.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                         cell_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                     ge_imp3a_defconfig    gcc-16.2.0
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
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2104-20261205    gcc-9.5.0  cocci
powerpc              randconfig-r2108-20261205    clang-22   cocci
powerpc              randconfig-r2109-20261205    gcc-12.5.0 cocci
powerpc              randconfig-r2111-20261205    clang-22   cocci
powerpc              randconfig-r2304-20261205    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261205    gcc-10.5.0 sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                         warp_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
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
powerpc64            randconfig-r2306-20261205    clang-24   sparse
powerpc64            randconfig-r2308-20261205    gcc-10.5.0 sparse
powerpc64            randconfig-r2310-20261205    gcc-9.5.0  sparse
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
riscv                randconfig-r2100-20261205    gcc-9.5.0  cocci
riscv                randconfig-r2102-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2103-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2303-20261205    clang-20   sparse
riscv                randconfig-r2308-20261205    gcc-9.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                           debug_defconfig    gcc-16.2.0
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
s390                 randconfig-r2101-20261205    gcc-14     cocci
s390                 randconfig-r2104-20261204    gcc-16.2.0 cocci
s390                 randconfig-r2110-20261205    gcc-11.5.0 cocci
s390                 randconfig-r2301-20261205    gcc-8.5.0  sparse
s390                 randconfig-r2309-20261205    clang-24   sparse
s390                 randconfig-r2309-20261205    gcc-10.5.0 sparse
s390                 randconfig-r2310-20261204    gcc-13.5.0 sparse
s390                 randconfig-r2310-20261205    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7780mp_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2106-20261205    gcc-11.5.0 cocci
sh                   randconfig-r2107-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261205    gcc-12.5.0 cocci
sh                   randconfig-r2301-20261204    gcc-10.5.0 sparse
sh                   randconfig-r2301-20261205    gcc-8.5.0  sparse
sh                   randconfig-r2302-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2305-20261205    clang-20   sparse
sh                   randconfig-r2306-20261204    gcc-13.5.0 sparse
sh                   randconfig-r2307-20261205    gcc-11.5.0 sparse
sh                   randconfig-r2311-20261205    gcc-10.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2102-20261205    gcc-14     cocci
sparc                randconfig-r2102-20261205    gcc-15.3.0 cocci
sparc                randconfig-r2105-20261205    clang-22   cocci
sparc                randconfig-r2110-20261205    gcc-13.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2103-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2104-20261205    gcc-15.3.0 cocci
sparc64              randconfig-r2105-20261205    gcc-14     cocci
sparc64              randconfig-r2105-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2302-20261205    gcc-8.5.0  sparse
sparc64              randconfig-r2304-20261205    clang-20   sparse
sparc64              randconfig-r2308-20261204    gcc-13.5.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261205    clang-24
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261204    clang-21   smatch
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2103-20261205    gcc-14     cocci
um                   randconfig-r2104-20261205    gcc-14     cocci
um                   randconfig-r2107-20261205    gcc-13.5.0 cocci
um                   randconfig-r2302-20261205    clang-20   sparse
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
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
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
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2100-20261205    gcc-14     cocci
x86_64               randconfig-r2104-20261205    clang-22   cocci
x86_64               randconfig-r2105-20261205    gcc-14     cocci
x86_64               randconfig-r2106-20261205    clang-22   cocci
x86_64               randconfig-r2300-20261205    clang-17   sparse
x86_64               randconfig-r2301-20261205    clang-20   sparse
x86_64               randconfig-r2303-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2304-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2306-20261205    gcc-9.5.0  sparse
x86_64               randconfig-r2309-20261205    gcc-9.5.0  sparse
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
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261205    gcc-13.5.0 cocci
xtensa               randconfig-r2300-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261204    gcc-10.5.0 sparse
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2306-20261205    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261205    gcc-10.5.0 sparse
xtensa               randconfig-r2310-20261205    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
