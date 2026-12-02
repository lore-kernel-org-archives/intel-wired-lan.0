Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FC606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XPhk8S6k;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ufhCEvmH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B90160A4D;
	Wed,  2 Dec 2026 00:23:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LgiytMUm3AJY; Wed,  2 Dec 2026 00:23:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F0ED66084B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796171007;
	b=SLgb2FASe6YrZYx0asmX60knuheAB0YOJl8AEipgRyWx+JBu4WDr9rp3AvMg2rodY20s
	 0canHEH5ujq+3a16g6FB6sqDCQdUwU7ILbq9GhsV7xDEkk8iObF+ahhiTZf+mAITzoG1/
	 WPQ5qJXgIEvyYagQy8D9y/oL+LbPRtPM6gGjZZjCrmjGZG5njlBqe0kRT4HYZlYnBtwMu
	 NwvBzXcXkGfXEhJwW5rYKpi/VkhJvA/0YTyradwrmd2u/uhU5QK6Vfwkw7KlnSvbHlkuL
	 QTW9YBnJ+eUjipKtUxIdyu7Vtwy6IZ+NzYYAvzMXZt9bipt4AKO5AVLTtr2nVDQ+RDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171007;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fhvt+MNbDQS2xMAVgSC98idT8GU2HDuoS5gnlK9eIfY=;
	b=qlTK1So/+ZjcxHDIQGj0nQLZgui+xHw8QwPY2MAsh1o1j49ObnABVimfJvWLFA/F+iGb
	 Qu9nl8e1o/NTX6VM2EtMdRGkw4RS8utD/ymUleR/MxoTU7/3CacEuyhXoFdv/r8++4jQZ
	 rKWSTBSUnGkeU2f/c3k8bz20D4+jpV7jeToUo2xNiBuV7HhlWJ/n0iP39ULGjpKrACybg
	 WMErVG+Vem3kkhEg4uvF52cdlamL2RcPwrsIH8k0S/YFjUACQZuKGJUlQL4QilX7LatCE
	 QiCewOVy6dRTmq8NdKRvuHnGFm3XWOoW1xOiihoZMhDZNQpNX/oYtvesG12ge++0D7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796171007;
	bh=fhvt+MNbDQS2xMAVgSC98idT8GU2HDuoS5gnlK9eIfY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XPhk8S6k9H2xi+Atm59H527fSiGpD3gxwP6OUBHaznPeo5Vo3LacnMVRDcjj6fHGw
	 yapz0qihsL5yeBZaqsdHeOoc2wIbOMUdggyJDVvZ/S56N+wPVi0uyjEewI91yOGvU0
	 kHXc24CktpnrdMC3wq1xdosTTEtfVUiG289b6NaL/9sXhY0aN57wwqHsAJngv0Dc5y
	 muT/Ft/Zgfh8F5iIc9K2jlSn6i+DWJRFNtlS2+bL+djBMonGTNnRXnhdbZE1u5WbUQ
	 edx0AmSwkPPV4e16Ba280S8h84mEdFYDPMgXql06aQclgUxxwqThpY3JaSOp0t1a2V
	 HHN8enRPlo9jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0ED66084B;
	Wed,  2 Dec 2026 00:23:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD0282BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 935B340669
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CDRJ9f2_gMU7 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:23:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5450D40508
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=195.10.208.50
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.50;
 helo=mout-b-105.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=ufhCEvmH
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5450D40508
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:23:23 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jfJQ01CWXz9tfW;
 Wed, 02 Dec 2026 01:23:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796171000;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=fhvt+MNbDQS2xMAVgSC98idT8GU2HDuoS5gnlK9eIfY=;
 b=ufhCEvmHHDsTro0CERUwUDsv0k6i9tk6YgONro4qY3ar4QaF1z2Zpmr6/afgW3vkXBmwD6
 016bSfI/nb5TB2ET06oWSv9v5GYboxYlRysSncK66ijEBSUhnQ4TQc4//Art6wkm7JDbnT
 4AFR3FD36PGpJfxem6jacb0XTFlAaYGPqzyWwbZC/7bt2SPZZM5OGahLxlKv5y1tem6jBj
 vg0fck1MQr5Da2R8Lm28HIbywkHLcPnsr9l05UjYRafTkybOgj/kjbI7Oz5004EnnQybei
 tUVxOUFeTKWZYkWCyIu7iaMQ8U89j8tuWOOwhzHYne6fwa9uF94iD5P3JN8klA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: [PATCH net v7 0/7] igb: fix runtime PM resume issues
Date: Wed,  2 Dec 2026 01:23:08 +0100
Message-ID: <20261202002317.3140591-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJQ01CWXz9tfW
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb can be runtime suspended when the link goes down (with
power/control set to auto). The suspend can deadlock with an RTNL holder
resuming the device, e.g. ethtool (patch 1). Resuming calls functions
that need RTNL without holding it (patches 3 and 5), XDP and XSK changes
race with a resume or follow a failed one (patch 6), and devices that
can't signal a wake-up are suspended anyway, so their port stays down
when the link comes back (patch 7).

Patch 2 fixes the XSK pool disable path when the device has fewer rings
than the stack has queues (a single Tx queue with VFs on 82576, or none
while runtime suspended); patch 4 keeps such queues while they still
have a zero-copy pool, so that it can still be disabled.

Tested with the 82576 emulated by QEMU, with test-only hooks to delay a
runtime suspend, to make the open fail on resume, and to force MSI with
a single queue on resume. Before/after this version: ethtool during a
runtime suspend hangs with RTNL held / completes, and the suspend is
retried; closing a zero-copy AF_XDP socket after a failed resume hangs
in napi_disable() with RTNL held / completes, then removing the XDP
program works. The runtime suspend tests ran without patch 7, as QEMU's
82576 can't signal PME. Not tested: real hardware and PME wake-up, a
real system sleep, PCI error recovery. Not run under KASAN.

Pre-existing issues left for a follow-up: in the XSK queue disable and
enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
vector, a failed buffer reallocation leaves the queue half torn down, Rx
wakeups fail on a queue without a Tx ring, and the XSK state isn't
handled during PCI error recovery; a failed igb_open() at the end of
igb_xdp_setup() leaves the NAPIs disabled; system resume rebuilds the
rings without RTNL; and an XDP program is checked against the buffer
size of rings that haven't been configured yet. igc has the same resume
issues (see the notes) and also takes RTNL when runtime suspending; its
fixes will be sent separately.

Changes in v7:
- patch 6: only update the software state on a detached device, and only
  check the Rx buffer size when adding or replacing an XDP program, as
  removing one failed after a resume with the interface down (Sashiko)
- patch 7: comments (Sashiko)

Changes in v6:
- new patch 1: don't wait for RTNL when runtime suspending (Sashiko)
- patch 2: the message and comment name the runtime suspended case
  (Sashiko)
- patch 3: the work item resumes the device first (Sashiko)
- patch 4: only zero-copy pools keep a queue (Sashiko)
- patch 5: don't cancel the work item in __igb_shutdown() anymore
- patch 6: handle a failed resume (Sashiko)
- added Janis's Reviewed-by to the unchanged patches 2 and 7

Changes in v5:
- new patch 3: keep the stack's Rx queues that still have an XSK pool
  (Janis)
- patch 4: cancel the work item before a suspend (Sashiko)
- new patch 5: resume the device before changing XDP or XSK settings
  (Sashiko)
- patch 6: check pci_dev_run_wake() when scheduling the suspend
  (Sashiko)

Changes in v4:
- patch 1: also handle queues with an Rx but no Tx ring, as with VFs:
  tear down the Rx ring and skip only the Tx part (Sashiko); subject
  changed from "don't disable rings ..." to "don't touch rings ..."

Changes in v3:
- new patch 1
- patch 2: set the real queue counts on system sleep resume and from a
  work item on runtime resume, and drop packets for queues the device
  doesn't have until then (Janis, Sashiko)
- patch 3 (now 4): link the NAPIs from the same work item

Changes in v2:
- patch 2 (v2 patch 1): keep setting the queue counts in __igb_open(),
  only skipping them on resume (Sashiko)
- mention the tested hardware in the commit messages

v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/

Antonio Quartulli (7):
  igb: don't wait for RTNL when runtime suspending
  igb: don't touch rings that don't exist when disabling an XSK pool
  igb: fix RTNL assertion when resuming from runtime suspend
  igb: keep the stack's Rx queues that still have an XSK pool
  igb: link queues to NAPIs under RTNL after runtime resume
  igb: resume the device before changing XDP or XSK settings
  igb: only allow runtime PM if the device can wake up

 drivers/net/ethernet/intel/igb/igb.h      |   2 +
 drivers/net/ethernet/intel/igb/igb_main.c | 185 ++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  42 +++--
 3 files changed, 187 insertions(+), 42 deletions(-)

-- 
2.56.1

