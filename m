Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7F4606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 07:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=934/Hyt5;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeBOAr92
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0953360FCD;
	Fri, 18 Dec 2026 07:22:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OyByOUuT4ZZo; Fri, 18 Dec 2026 07:22:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B63660FAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797578534;
	b=kZff0hohc5t8rAEiWjbYbQTGQ3G8Ru5SvCIb8iGijwzQKoSRs159+qG/Y9kqC8kicBdM
	 Yl7e1NOZB07r8fLB0i9Njw9NEEpRO9vt4sDTthmcLYjb1QxXCctZlVYM93dm6ZydighK4
	 Vh+5bntH2Ty/E3VcnqhJioL4Fh3BKQc1MSIMG99Jt4OT7Z3wdqMH+vNalwWO4p+iKSQrc
	 tbb6yc/Qv4p6wrEmflxJS4MgzZ3Xka1W9nB7uUfDGLT3qe58PCx9bHRs9Ku5mCbNj9i9q
	 tqGqLtJqgW6g11lTJ5gBIpfcjGRN5c/89/Xm6VnC0lhao3jHxcy0wq0lf/Pj5p9pgIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797578534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D9w8ztuJWln3zj0hCmsnERUfuSo/iFHKETLfnrqiRK4=;
	b=rA6AIouV7uHJyUBgQXrxJ25ZGXDVMxOIgJJdUUHmmmJhNZ86A+Gqi4PgxK6JOmIgxH8i
	 Bj0sB/Rq3q2FhYJEX1ZSEmF6ElwFMtloYjc1210xlGwrYITWxadAC4cWKoVWRgpw9b3NR
	 1hB/hXVfmcgrK2jusUxX8Nw8lKH7NiuQPS+2prcKLs/kEtCYaFp1heryNwhvZ2Jp6R9mE
	 SBt5K9ik9IauyFJ6gpSz/r/PiRi8I3aCv/LqxJWuPjh9PAkKMGWlLGHpahBA7U/j4qa68
	 UySnK6GGipGE0TX03d1KgkXij3r8j316H7ziFXWpXIIsFAJ3VV/IDdywEZfxzvMj4Qw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797578534;
	bh=D9w8ztuJWln3zj0hCmsnERUfuSo/iFHKETLfnrqiRK4=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=934/Hyt5NdUr/NOaUsfZ3QcJPXSkThbDlSBTMelvXL/tajdOca1ig8Yox6KcQOIw2
	 sOfHBgLf0slKqiUw1YMpIqLDLu0cjaPn5nRkHycxuMcuEAZJaEx3u7qmuHmhDxDxfc
	 3gDnZ6u3Spt6QnTtRxMLwBSNrzju/ul6HtB6bPZ2vK3SJkiseP1zzgftthAmz5VcQu
	 5Vnk6+ddcsh8fx+ZuyF1WgfR5PfrXMvTfRRqhu1CaaomPWyCIJRNcWQrTdWHTDb/6D
	 X3pO4QcZkjEkp+p1exmvTQ6A17hC+SJXuhms4Gg3CnNNOsU1nxRJSS1hDEY4QXraHP
	 u120z6ZvaKcBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B63660FAD;
	Fri, 18 Dec 2026 07:22:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FE93111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4499341026
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PLN7WEb53F6E for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 07:22:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4B38240C55
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.4
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=VeBOAr92
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4B38240C55
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 07:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797578533; x=1829114533;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=uea4UdZ9dkIy7WI5MVTeST/OvgxZIvxkNvW7r83/ZsE=;
 b=VeBOAr92wSRY31XJa8fS1AKlLAxJrw+Cqd2UIDIJh8cLUO2USHqTHssq
 kQ8d6XTWSDIr2Yj71dUB9+ozdb/6FQcBq4flAB6mtYed1xnhm5xChtzYF
 ZhBLEPhszgWN/cBm+TpSWzSMnQ1Xqf/YZX4b3ToVaa7U8WHTDDta3v/dT
 7LL1Ros4A9TA70rH1kNffGUi7Fs5BKd2cfZHNdCnqLAVSJhRUwDKoUhwc
 PnewqgHgwKYxgSjkxsp2dzIwdwaWVoYfZFpWhtHxz9S3xLLJVOjC0B64h
 m5ncGICVjigt6sY06WL7AVdVPGilYQDjZIX4Y77Vtw+GzMhVdMOxjhZmJ Q==;
X-CSE-ConnectionGUID: /jZVRwgPRYeKa1RysooRzw==
X-CSE-MsgGUID: r/pBfOH5RMuVLd/Tmnnr2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1488854"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1488854"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:22:11 -0800
X-CSE-ConnectionGUID: NisSF/BPQyqF864FhtI/Fg==
X-CSE-MsgGUID: r6owNEJsSsufYSQbsPNPqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19621656"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 17 Dec 2026 23:22:11 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-next v5 0/2] ice: eRoT adapter NVM update guard
Date: Fri, 18 Dec 2026 08:22:07 +0100
Message-ID: <20261218072209.2995-1-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parse the external Root of Trust capability and reject a PLDM capsule
that does not carry every component an eRoT adapter authenticates,
before any flash bank is erased.

Changes in this v5 respin:
  - Fix the Shadow RAM word used as the AdminQ module typeID of the
    fw.pqc_manifest bank: 0x4E names the immediate values pointer, the
    manifest bank is at 0x80. Squashed into 2/2.
  - Commit message of 2/2 extended with the hardware evidence for the
    new value.
  - 2/2 also orders the new dev_caps declaration in
    ice_devlink_flash_update() by length, as netdev requires.
  - Reviewed-by tags of Przemek Kitszel and Tomasz Lichwala are carried
    from v3; 1/2 is unchanged and 2/2 changes by one define plus that
    declaration move.

v4: https://lore.kernel.org/all/20261201152002.52045-1-aleksandr.loktionov@intel.com/

An E835-XXV-2 adapter with an eRoT present is available for testing;
Tested-by from the tester will follow on this thread.

Aleksandr Loktionov (2):
  ice: parse external Root of Trust capability
  ice: reject partial NVM update on eRoT adapters

 Documentation/networking/devlink/ice.rst      |  24 +++
 .../net/ethernet/intel/ice/ice_adminq_cmd.h   |   1 +
 drivers/net/ethernet/intel/ice/ice_common.c   |   7 +
 .../net/ethernet/intel/ice/ice_fw_update.c    | 192 +++++++++++++++---
 drivers/net/ethernet/intel/ice/ice_type.h     |   4 +
 include/linux/net/intel/libie/adminq.h        |   1 +
 6 files changed, 202 insertions(+), 27 deletions(-)

-- 
2.56.0

