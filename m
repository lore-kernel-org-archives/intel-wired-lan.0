Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8012E606A339
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wokFegWB;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kVIIx09k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5723780E67;
	Wed,  2 Dec 2026 12:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWy7o6GehZXu; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74CAC80E63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796215811;
	b=PKQDffotElBGeIj5GIsFV/lYvZO/TMMuvbkLg9uRK3wbRsKT7k3lzwHerDFG9Lzh7dR6
	 kRzx4nDfBiyKvuJEJmI6MhM/YC6zepS7JWquPIhZValT5GTffBYubjZF7K+IRwKY0xyvv
	 aXlgak8zEhLI7hDJIRpscM7vk6hVLVYDWCx38ig1cbzM+7mqPRE64k/FQQlA/B/zlKD0h
	 D2YKOBbZg3NIPO56S6evyet/xetYbZGZiVxQLvwGO5JAhAknNVx7QDo+kwKlFfvDYDEN1
	 B9g0teJ0zIYJF+Y5mq2A0XeAaijHhfA/+OxLlHO/P0ankE90vu7CvXt5YufmnHqkSLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215811;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JYLpKOxT0ey2KKfs26h7wfZttGKN79iHuwCkr2eCZqo=;
	b=iPXiGjzw4lk3RFY+f2wd6PS8/shWZ58cbr9MMAqqMAyi0u8IV3hMe0+EcOfKAZfapgeK
	 BDomPRi6xLuaRY8MdXW0dr59kBtYK5I7UhseoZnqy+TBEh/+ptfr2mU32yzLgABnbzRL9
	 22bm6Aehb3I3GTHBwefP4H8PkUmxDH88pGOhNk4/CD5sqpmsXzKQx4vA4IxJceM9AjGd6
	 0V0dgTKllaoZqndoXxQZisY3Um3ySZQ/D4KGjL4S3QaC7TZCyqA2oud0t9ID4jD3xJtQr
	 3iK6/pkviS1twtgk9bBUm5s7c8eSd5SBzR5KleCYGqSgsjwHNNjxO1fniyTodNfYi/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796215811;
	bh=JYLpKOxT0ey2KKfs26h7wfZttGKN79iHuwCkr2eCZqo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wokFegWBuDti5jZDoz7+kzYuwbBspbjEr7Tf9hbiCucB60wtPD7VanXw1M8loHWP6
	 IL8/jdNrfWA0ciuvPw3ZQ7gXh0KTevTVy5fHG+XTFbsqVwsg3Snb+vSiMcmYj1+knV
	 YM30Q1ZPOybr+Oh5H27sFsOyMoQ6S06zFxJW8zJc03AWU9Wp5rSR9azUqVvbiPia0P
	 pyMO5llGHGeYOHbeeBth/a78GD4fASahB6jUTi86sQ+WJQGGU69PEntnQvAozx3njm
	 8eki670MO5m6JUfydBn1F2WI/KwFOjMeDBvqz+xCZRFK86pTWPF/Z2lcS8Kp6OYpiy
	 uhc5u8UMft2vQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74CAC80E63;
	Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CDCD3C0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A99E6078F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tuzIBIsmo9oa for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:50:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3DB50606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=kVIIx09k
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3DB50606C2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796215809; x=1827751809;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=JYLpKOxT0ey2KKfs26h7wfZttGKN79iHuwCkr2eCZqo=;
 b=kVIIx09kALcdI4JoPooC1DN9gP3zo4EhBTuA+KQhNowTOphR4PSYnclk
 f4q9HzS70+Kfi2uCaE27POvS267MAI9XIvSNd9WS5D2WiL033jNb+yPFI
 /HH6CuwW0DKJdIfFoSistAo9Xb0LddPsHHtTqWpsCI6ZD9/bMSCqvefxy
 hVQyuNT4kiiirFt6OS4m/QRYN9iIYHw99OMkIxppTcnTasCtwTqQDkLMR
 wqMQ1VhMx88F1XSPefDIHrBFBuaGpwzTFlc+rHkCASKLbAe7jchV/PhvL
 GToPieC9zYS9goSSWXslCHMwFdmONBHaRrCi502JZIfAZ0tN3b/lfQQPy A==;
X-CSE-ConnectionGUID: EMLLfjA8S2uCpN/+hpSZuA==
X-CSE-MsgGUID: 0ifExlzxSy2EOQTYEAChww==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052195"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052195"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:50:07 -0800
X-CSE-ConnectionGUID: ZEEQevqiQoqy6iCd1dPEew==
X-CSE-MsgGUID: cCVRwXRMQLObpz7vV35VFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15168088"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:04 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 118102FC50;
 Wed,  2 Dec 2026 12:50:01 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org, andrew+netdev@lunn.ch, Petr Oros <poros@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
Date: Wed,  2 Dec 2026 13:48:00 +0100
Message-ID: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are fixes for problems that are already there upstream, found
while working on the XLVF series for ice and iavf (more than 16 queue
pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
for net first.

Patch 1 fixes the queue count passed to the FW when ice moves VF queues
between ports of a bond: only the queues with a valid TEID are filled
in, but the command got the number of all of them. Reported by Sashiko
on XLVF v7.

Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
a VF, which could race with a VF reset started by the PF and oops.
Reported by Petr on XLVF v7, XLVF also extends this path.

Patch 3 makes the devlink dev messages fit any number of nested devlink
instances. ice already nests one for each subfunction in the devlink of
its PF, and XLVF will nest the VF devlinks there too.

Known, not addressed here, as XLVF does not depend on them: the MSI-X
change remaps the vectors of the other inactive VFs without their
vf->cfg_lock, and its fallback to the old vector count, after a failed
VSI rebuild, can fail too.

[1] https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com

Przemek Kitszel (3):
  ice: move only the valid VF queues on LAG reclaim and reset rebuild
  ice: lock VF config while changing its MSI-X vector count
  devlink: make room for many nested instances in a dev message

 Documentation/netlink/specs/devlink.yaml   |  1 +
 net/devlink/devl_internal.h                |  2 +
 net/devlink/netlink_gen.h                  |  1 +
 drivers/net/ethernet/intel/ice/ice_lag.c   |  4 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c |  7 ++++
 net/devlink/core.c                         | 13 ++++++
 net/devlink/dev.c                          | 48 +++++++++++++++++++---
 net/devlink/netlink.c                      | 14 ++++++-
 net/devlink/netlink_gen.c                  |  1 +
 9 files changed, 82 insertions(+), 9 deletions(-)

-- 
2.51.1

