Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9772606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aMMnhzlM;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FL6G3vj8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9DD880E51;
	Wed,  2 Dec 2026 12:32:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bLY7LmQx3N2M; Wed,  2 Dec 2026 12:32:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2EAF80E55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796214729;
	b=lPWvszYLU6OwsVhJKyC6ZjFzLGk+aacg+54sofePNIpcjMqKjsbaKWbBxUnBd/L5m/m2
	 Clyi59BHQcRfq45llrGv9u021ANKH0VsScE5L8TqG99t+qbYEtW1so++YYCgDYBVux1w6
	 1vB3AXNGnEURswqgm398K1JeOGpAsKHl9fjISv0iCb2WuTEzHj0rgsSjXfMXVs62p1HzL
	 qX4tyWCWJcOmGp0+UhIQCjvLCyxWymz12EP9vC66GqSV1OVv7MmXjKZol21QRwISFRZmx
	 WpeRp8ICECZEJLPawGvsP1PhuQE64WE9rqcth1EHhoPwVRtePa7rZ93Dscksof/BWJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796214729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Subject:Message-ID:
	 User-Agent:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=braUhVdjpRZnNC2OmVooRky+zJWKGdoRIRm+5Kwy3LA=;
	b=EwORTndBBoIJDAVguai1SJBY0WTyEq+j2UjSEAXWNMSWU/+w8m53T3Yasj7KAPoWck4g
	 QUpNlgHohLs4FN6kO+efYUmPn4YfjuGgqrnepB5Jz6Iwju/26qeFLzQLjFJLaqTk4ujOr
	 0ikcG/76BQ5/JrnUYjBdgHa0z8OfRVqCnP02BBWSz1uHEfIbxiuQHiHxqV66tFExt3RFM
	 JaNljv6BsQDIVM+oXlSZqLhPfbxfok0GEg/GQPwYiJYdvuCFq3kc7qmMqKyfBMUMiRukM
	 YArHkoEWyvwUAgX7g1p36cL7eaG5PBe7TXP9nutQbsRqciPH89iKrqHi+phOxtcU3qA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FL6G3vj8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796214729;
	bh=braUhVdjpRZnNC2OmVooRky+zJWKGdoRIRm+5Kwy3LA=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aMMnhzlMm4jbpI7ts8kui/vtDbN8/0ZvAZUfuqg1ki7y5xhyhqtettf7uif0Y1eLH
	 tHKQxbfDiiYc0DEb056p2f6f0okS2cc7N3zKDxkB9B8/nOz/yq/O9BPPKptIN0wf9s
	 D/d5iP1wwdM6kaq1ZPFIlZyfojYvYL+U8Atirzq6ddzSlt+k8M/tJ5HjDaBh1FBJT3
	 Mb9GVDIrMYPTyu7DZ4ibi/9ITnIzZKDo0OpO7qNzUtIxf3j3eZn6L0ClFowd96Ilqq
	 1ERSl59JhaSLcNxUxPphwXleOQPhyOcUpUjXcPcDG1puXkMm1E9q4vt9ei8WoT92U+
	 p6DxzIeNYEZ1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2EAF80E55;
	Wed,  2 Dec 2026 12:32:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B0823C0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:32:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E46E080E55
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:32:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id McYsZCRfZIMu for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:32:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4579C80E50
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=FL6G3vj8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4579C80E50
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796214726; x=1827750726; h=date:from:to:subject:message-id;
 bh=braUhVdjpRZnNC2OmVooRky+zJWKGdoRIRm+5Kwy3LA=;
 b=FL6G3vj8lDi0cPLBeDnOW5lqMDwr+NtInUw/Y4kHxMjNergUHfgnTBMD
 Iu3yaMJFbgd/M+FYbqp2miTLHujnGSbTUQv6OiJZOKfIs09XgoDZIQcEL
 +7/a3DtuwrUdwmCjBBqWmt2uDTWhqwgCSRj2d/35gee47t55evT4g4irH
 C41ESZ7trHozoWI3sox8IAqn8N26dPp//x+k5D2+G4O3Buu35CkLNr1fy
 x/LCOTUyGCXJJHWIIVYwXPFQ67mqwPc0ZqAqiZTew2ob0GA2Sy6/hyMNj
 pbLfAS+tZEBygm+bWWYyzBM2Kg+qoa/HIjV+Nviwl9jZSdbAImC1hBaCr A==;
X-CSE-ConnectionGUID: mEYMox2fTmO3yZVznFLcew==
X-CSE-MsgGUID: U+GxyGgxQt6YoIrW18vMUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5138435"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5138435"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:12:16 -0800
X-CSE-ConnectionGUID: N2vblU1uSI+xCHMzpfyecA==
X-CSE-MsgGUID: oIm6OyacToOcuA+NdxjPHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15265514"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
 by fmviesa011.fm.intel.com with ESMTP; 02 Dec 2026 04:12:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xYjC0-00000001ekN-0ZPz;
 Wed, 02 Dec 2026 12:12:12 +0000
Date: Wed, 02 Dec 2026 20:12:00 +0800
From: kernel test robot <lkp@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>
Subject: [tnguy-next-queue:main] BUILD SUCCESS
 d35a725a7c96504f7deece4dfaa83bee6a98fe0e
Message-ID: <20261202201200.fOtGIbFz-lkp@intel.com>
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
branch HEAD: d35a725a7c96504f7deece4dfaa83bee6a98fe0e  net/sched: act_ife: return -EAGAIN after dropping rtnl_lock in load_metaops_and_vet()

elapsed time: 1476m

configs tested: 717
configs skipped: 18

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2101-20261201    clang-24   cocci
alpha                randconfig-r2103-20261201    gcc-15.3.0 cocci
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2104-20261201    clang-24   cocci
alpha                randconfig-r2106-20261201    gcc-14     cocci
alpha                randconfig-r2106-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261201    gcc-14     cocci
alpha                randconfig-r2300-20261201    gcc-13.5.0 sparse
alpha                randconfig-r2301-20261130    gcc-16.2.0 sparse
alpha                randconfig-r2301-20261201    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261201    gcc-16.2.0 sparse
alpha                randconfig-r2305-20261201    clang-24   sparse
alpha                randconfig-r2307-20261201    gcc-12.5.0 sparse
alpha                randconfig-r2307-20261201    gcc-8.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    clang-24
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2101-20261130    gcc-14     cocci
arc                  randconfig-r2101-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261130    clang-22   cocci
arc                  randconfig-r2107-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261130    clang-22   cocci
arc                  randconfig-r2300-20261130    gcc-16.2.0 sparse
arc                  randconfig-r2300-20261201    gcc-15.3.0 sparse
arc                  randconfig-r2306-20261201    gcc-14     sparse
arc                  randconfig-r2311-20261201    clang-24   sparse
arc                  randconfig-r2311-20261201    gcc-10.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2104-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2107-20261201    clang-22   cocci
arm                  randconfig-r2108-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261201    clang-24   cocci
arm                  randconfig-r2302-20261130    gcc-16.2.0 sparse
arm                  randconfig-r2303-20261201    clang-24   sparse
arm                  randconfig-r2307-20261201    gcc-15.3.0 sparse
arm                  randconfig-r2309-20261201    clang-24   sparse
arm                  randconfig-r2310-20261201    gcc-9.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-14     cocci
arm64                randconfig-r2105-20261201    clang-24   cocci
arm64                randconfig-r2109-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2110-20261201    gcc-8.5.0  cocci
arm64                randconfig-r2111-20261201    gcc-8.5.0  cocci
arm64                randconfig-r2302-20261201    clang-24   sparse
arm64                randconfig-r2302-20261201    gcc-13.5.0 sparse
arm64                randconfig-r2307-20261201    gcc-15.3.0 sparse
arm64                randconfig-r2308-20261201    gcc-10.5.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2101-20261201    gcc-14     cocci
csky                 randconfig-r2102-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261201    clang-20   sparse
csky                 randconfig-r2300-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    gcc-15.3.0 sparse
csky                 randconfig-r2307-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2308-20261130    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2310-20261201    gcc-12.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2104-20261201    gcc-14.4.0 cocci
hexagon              randconfig-r2108-20261201    clang-24   cocci
hexagon              randconfig-r2109-20261130    clang-22   cocci
hexagon              randconfig-r2111-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2302-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2305-20261201    gcc-16.2.0 sparse
hexagon              randconfig-r2308-20261201    gcc-8.5.0  sparse
hexagon              randconfig-r2309-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261201    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2102-20261201    clang-24   cocci
i386                 randconfig-r2102-20261201    gcc-14     cocci
i386                 randconfig-r2102-20261201    gcc-16.2.0 cocci
i386                 randconfig-r2104-20261201    gcc-13.5.0 cocci
i386                 randconfig-r2109-20261201    clang-24   cocci
i386                 randconfig-r2111-20261130    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261130    gcc-14     sparse
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2305-20261201    gcc-10.5.0 sparse
i386                 randconfig-r2311-20261201    gcc-14.4.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2100-20261201    gcc-11.5.0 cocci
loongarch            randconfig-r2100-20261201    gcc-15.3.0 cocci
loongarch            randconfig-r2102-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2104-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-16.2.0 cocci
loongarch            randconfig-r2110-20261201    gcc-14     cocci
loongarch            randconfig-r2111-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2307-20261201    gcc-10.5.0 sparse
loongarch            randconfig-r2308-20261201    gcc-9.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           atari_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2100-20261130    gcc-14     cocci
m68k                 randconfig-r2102-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261201    clang-24   cocci
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2111-20261130    clang-22   cocci
m68k                 randconfig-r2300-20261201    clang-24   sparse
m68k                 randconfig-r2301-20261201    gcc-16.2.0 sparse
m68k                 randconfig-r2303-20261201    gcc-10.5.0 sparse
m68k                 randconfig-r2307-20261130    gcc-16.2.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    gcc-15.3.0 sparse
m68k                 randconfig-r2311-20261130    gcc-16.2.0 sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2100-20261201    gcc-14.4.0 cocci
microblaze           randconfig-r2101-20261201    gcc-14     cocci
microblaze           randconfig-r2101-20261201    gcc-14.4.0 cocci
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2102-20261201    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261201    clang-24   cocci
microblaze           randconfig-r2300-20261201    gcc-16.2.0 sparse
microblaze           randconfig-r2301-20261130    gcc-14     sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2305-20261201    clang-24   sparse
microblaze           randconfig-r2306-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-15.3.0 sparse
microblaze           randconfig-r2306-20261201    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261201    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2101-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261201    gcc-8.5.0  cocci
mips                 randconfig-r2104-20261201    clang-24   cocci
mips                 randconfig-r2108-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261201    gcc-15.3.0 sparse
mips                 randconfig-r2303-20261130    gcc-14     sparse
mips                 randconfig-r2304-20261201    clang-24   sparse
mips                 randconfig-r2306-20261130    gcc-16.2.0 sparse
mips                 randconfig-r2310-20261201    gcc-8.5.0  sparse
mips                            rs90_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2103-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2104-20261201    gcc-11.5.0 cocci
nios2                randconfig-r2104-20261201    gcc-14     cocci
nios2                randconfig-r2104-20261201    gcc-15.3.0 cocci
nios2                randconfig-r2105-20261201    clang-24   cocci
nios2                randconfig-r2109-20261130    gcc-16.2.0 cocci
nios2                randconfig-r2111-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2304-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2307-20261201    gcc-14     sparse
nios2                randconfig-r2310-20261201    gcc-8.5.0  sparse
nios2                randconfig-r2311-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2311-20261201    gcc-12.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2105-20261201    gcc-11.5.0 cocci
openrisc             randconfig-r2105-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2108-20261201    clang-22   cocci
openrisc             randconfig-r2110-20261201    clang-24   cocci
openrisc             randconfig-r2110-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2302-20261201    gcc-15.3.0 sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2100-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2108-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261201    clang-24   sparse
parisc               randconfig-r2303-20261201    gcc-15.3.0 sparse
parisc               randconfig-r2305-20261130    gcc-16.2.0 sparse
parisc               randconfig-r2305-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2306-20261201    clang-24   sparse
parisc               randconfig-r2306-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2306-20261201    gcc-8.5.0  sparse
parisc               randconfig-r2311-20261201    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       ppc44x_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2102-20261201    clang-24   cocci
powerpc              randconfig-r2103-20261201    gcc-13.5.0 cocci
powerpc              randconfig-r2105-20261201    gcc-14.4.0 cocci
powerpc              randconfig-r2107-20261201    clang-24   cocci
powerpc              randconfig-r2108-20261130    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2301-20261201    clang-24   sparse
powerpc              randconfig-r2305-20261201    gcc-15.3.0 sparse
powerpc              randconfig-r2307-20261201    gcc-9.5.0  sparse
powerpc              randconfig-r2308-20261201    gcc-14.4.0 sparse
powerpc              randconfig-r2311-20261130    clang-24   sparse
powerpc              randconfig-r2311-20261201    gcc-8.5.0  sparse
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261201    clang-24   cocci
powerpc64            randconfig-r2101-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2106-20261201    clang-24   cocci
powerpc64            randconfig-r2107-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261201    clang-20   sparse
powerpc64            randconfig-r2303-20261201    clang-24   sparse
powerpc64            randconfig-r2305-20261130    gcc-14     sparse
powerpc64            randconfig-r2306-20261130    clang-24   sparse
powerpc64            randconfig-r2307-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261130    clang-24   sparse
powerpc64            randconfig-r2308-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2309-20261130    clang-24   sparse
powerpc64            randconfig-r2309-20261201    gcc-12.5.0 sparse
powerpc64            randconfig-r2310-20261201    gcc-14     sparse
powerpc64            randconfig-r2311-20261201    gcc-15.3.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2102-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2102-20261201    gcc-14     cocci
riscv                randconfig-r2105-20261130    gcc-14     cocci
riscv                randconfig-r2110-20261201    clang-22   cocci
riscv                randconfig-r2303-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2304-20261130    gcc-16.2.0 sparse
riscv                randconfig-r2304-20261201    clang-20   sparse
riscv                randconfig-r2305-20261201    clang-20   sparse
riscv                randconfig-r2305-20261201    gcc-16.2.0 sparse
riscv                randconfig-r2308-20261201    gcc-15.3.0 sparse
riscv                randconfig-r2309-20261130    gcc-16.2.0 sparse
riscv                randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2105-20261201    gcc-15.3.0 cocci
s390                 randconfig-r2107-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2109-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2110-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2301-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2304-20261201    gcc-13.5.0 sparse
s390                 randconfig-r2304-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2306-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2308-20261201    clang-24   sparse
s390                 randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2311-20261201    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2100-20261201    clang-24   cocci
sh                   randconfig-r2100-20261201    gcc-14     cocci
sh                   randconfig-r2103-20261130    gcc-14     cocci
sh                   randconfig-r2103-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2103-20261201    gcc-14     cocci
sh                   randconfig-r2103-20261201    gcc-14.4.0 cocci
sh                   randconfig-r2104-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2107-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261201    gcc-8.5.0  cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2108-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2303-20261130    gcc-16.2.0 sparse
sh                   randconfig-r2306-20261201    gcc-12.5.0 sparse
sh                   randconfig-r2306-20261201    gcc-9.5.0  sparse
sh                   randconfig-r2310-20261201    gcc-15.3.0 sparse
sh                           sdk7786_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                    sh7770_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261201    gcc-11.5.0 cocci
sparc                randconfig-r2102-20261201    gcc-14.4.0 cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2107-20261201    gcc-14     cocci
sparc                randconfig-r2109-20261201    clang-22   cocci
sparc                randconfig-r2301-20261201    gcc-15.3.0 sparse
sparc                randconfig-r2302-20261130    gcc-14     sparse
sparc                randconfig-r2302-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2304-20261201    clang-24   sparse
sparc                randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2309-20261201    gcc-9.5.0  sparse
sparc                randconfig-r2310-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261201    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261201    gcc-14     cocci
sparc64              randconfig-r2102-20261201    gcc-11.5.0 cocci
sparc64              randconfig-r2103-20261201    gcc-16.2.0 cocci
sparc64              randconfig-r2104-20261130    gcc-14     cocci
sparc64              randconfig-r2109-20261201    gcc-8.5.0  cocci
sparc64              randconfig-r2110-20261201    gcc-9.5.0  cocci
sparc64              randconfig-r2111-20261201    clang-22   cocci
sparc64              randconfig-r2304-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-24   sparse
sparc64              randconfig-r2308-20261201    gcc-10.5.0 sparse
sparc64              randconfig-r2308-20261201    gcc-12.5.0 sparse
sparc64              randconfig-r2308-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2309-20261201    gcc-14.4.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261130    clang-17   smatch
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2100-20261201    gcc-16.2.0 cocci
um                   randconfig-r2101-20261201    clang-24   cocci
um                   randconfig-r2101-20261201    gcc-13.5.0 cocci
um                   randconfig-r2104-20261201    gcc-14     cocci
um                   randconfig-r2106-20261201    gcc-8.5.0  cocci
um                   randconfig-r2109-20261201    gcc-14     cocci
um                   randconfig-r2111-20261201    gcc-14     cocci
um                   randconfig-r2111-20261201    gcc-9.5.0  cocci
um                   randconfig-r2300-20261201    gcc-10.5.0 sparse
um                   randconfig-r2303-20261201    clang-20   sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2309-20261201    gcc-15.3.0 sparse
um                   randconfig-r2310-20261130    gcc-16.2.0 sparse
um                   randconfig-r2311-20261201    gcc-9.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1000-20261202    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1001-20261202    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1002-20261202    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1003-20261202    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1004-20261202    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-1005-20261202    clang-22
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2102-20261130    gcc-14     cocci
x86_64               randconfig-r2105-20261130    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2106-20261201    clang-22   cocci
x86_64               randconfig-r2107-20261130    clang-22   cocci
x86_64               randconfig-r2108-20261130    clang-22   cocci
x86_64               randconfig-r2110-20261201    gcc-8.5.0  cocci
x86_64               randconfig-r2302-20261201    clang-20   sparse
x86_64               randconfig-r2302-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2303-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2308-20261201    gcc-14     sparse
x86_64               randconfig-r2309-20261201    gcc-15.3.0 sparse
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
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261201    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2305-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2306-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2307-20261130    clang-24   sparse
xtensa               randconfig-r2309-20261201    gcc-10.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
