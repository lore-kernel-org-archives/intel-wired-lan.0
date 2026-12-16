Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6A260A2629
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JHQ3Axe6;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lu7Ulm8d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92AA040F25;
	Wed, 16 Dec 2026 10:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bkGhlolUzyRA; Wed, 16 Dec 2026 10:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BE7540F00
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416640;
	b=KwvQVYGfqn2RDpM8Z4NH7+0oWaTE400xmDoip5asM6wVug4N1r9jiHYOaS5ikRGCmdVm
	 deNHf4pfAZ5x2ZciFsAgnhVIzTq5j2dYfp/QH1LPH857hBGxAJp/N8M87XDa3gYmX4yX0
	 JFh5ESAFM3qdFa/pQYv1ttuiRl1/CkeMkRcOmBXNDqk4a3JdNGnC5/M49AArY2XO0LGep
	 nwXhP+OXs+/vSAacqUBn9jx4+bFAAW/BtOsoVRE+htMLrEygDrvNBHzwE6ByHiy/vYviW
	 3OqkEPG636OjT/ATYqN7rCFKItcQrXCxLijhOCJg6nnirv4CoxMpXF7IwVo0ubhS+EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lmwszgMHfg1B/Jo1Qr+7wpbh37EjPIknKfEtTlICa2Q=;
	b=YWLIe0dYDj3K49Je7z+hC3syNJ8r50T2YgdHj3Stlke/XcD5esW0HBadNWfBlUKBovFv
	 h0DSk2w2UhZ6n7aR6M+AyuwYQXQRZDOwfSWleOlaSMwMPpPACUhli64Xnc2jLDMtdl8Cx
	 Pavvf+4wkXyv9MGvaYU1h8Pa2BVU+hZ7flBFZXvswk5wBbIxRHNLKu77kZ/i4DLhLrlQA
	 oaWAHbsoKNqlRZLwiLRsdGVzq7xk807JHHeQtaUIJg+TzQoRLCpvuk69Wn8yAxNdxF/XA
	 jR3vUdrXfLOrnDl55mQvGa2XC7lE2jV897C6NarKjYFCxmanKsJW2PG0YHShAzCr+zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416640;
	bh=lmwszgMHfg1B/Jo1Qr+7wpbh37EjPIknKfEtTlICa2Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JHQ3Axe63a03Pr9XC3OC+POYXmUhNdiwAyeBV1g+lSJzpnt5Pghj6B+HGerNRNd6P
	 0yoFC+3hYtcb2xMayWqKl2jkAzJW0J0k2E84iktONXj8bdkbO6GudGDogCaLH6Xkzt
	 /NXBIRfBLZrKokPjfdkMS1tGUAgz7pxvzC0pVKtKsZKwfpeenj6M5vBnJ7JCzMweJK
	 KOzEHMJ8Hm0i4GYKV2EFWU31j3ypw67mNRkaWiQqnY7kj5HLwDXVajDiK5vbhVce1n
	 BjkD0kWIx9PmJRPN89fYMl6XXMa/6cJe27nXCV8CTMjxIcbJsVsTGQ87I5esB3lp8R
	 SbMNwy19pQmDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BE7540F00;
	Wed, 16 Dec 2026 10:24:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FAD4111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2172C60DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id REUw8ZHbVpq1 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03D446064E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::107"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::107; helo=mout-b-107.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=lu7Ulm8d
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org
 [IPv6:2001:67c:2050:102:465::107])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03D446064E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:53 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jq94Q351Dz3wZ9;
 Wed, 16 Dec 2026 11:23:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416630;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=lmwszgMHfg1B/Jo1Qr+7wpbh37EjPIknKfEtTlICa2Q=;
 b=lu7Ulm8d46juasUFoO2RzGY7XAT9z+pQxKmYJcS1ZYaAImIUSLRwthly7YCPruAWXQOXpu
 n2XdiUmLyoG3KBpaIf1VBjVS2coHg7t4TL5ZwZGy+fV4X2N2gAD1gl1LN9HFFN6lsGCSyj
 wJgrwue/XUBQujjjNx3KAxHNJABdEsmOElF7UDA/+ODFT6edmeJpOKBYky0s1R1gjeIO2c
 rEExxOgZEsbF72eZF/6VHOAtviKyvpRt+JNBENkKCrX1ohN3129PhD8C5IompCAEDZQFMh
 NI8/dtPeEuBMkjp0EctQBqs/fz1xeSCfOxXNinkrw96i8gG/NQ2d2utToXwZKA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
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
Subject: [PATCH net v9 0/6] igb: fix runtime PM resume issues
Date: Wed, 16 Dec 2026 11:23:38 +0100
Message-ID: <20261216102346.2580138-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq94Q351Dz3wZ9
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb can be runtime suspended when the link goes down (with power/control
set to auto). The suspend can deadlock with an RTNL holder resuming the
device, e.g. ethtool (patch 1). XDP and XSK changes race with a resume
or follow a failed one (patch 2), resuming calls functions that need
RTNL without holding it (patch 4), and devices that can't signal a
wake-up are suspended anyway, so their port stays down when the link
comes back (patch 6).

Patch 3 fixes the XSK pool disable path when the device has fewer Tx
rings than the stack has queues (with VFs on 82576); patch 5 keeps the
stack's Rx queues while they still have a zero-copy pool, so that it can
still be disabled.

Patch 2 adds a mutex, rpm_lock, held by a runtime resume while it
rebuilds the rings and by igb_xdp(), which uses them: a runtime resume
can't take RTNL, and a failed one can be retried without it. The lock
order (RTNL, then rpm_lock) is documented in struct igb_adapter, and
igb_xdp_setup() and igb_xsk_pool_setup() assert both locks.

Tested with the 82576 emulated by QEMU, with test-only hooks to delay a
runtime suspend, to make the open fail on resume, and to force MSI with
a single queue on resume. Without/with this series: ethtool during a
runtime suspend hangs with RTNL held / completes, and the suspend is
retried; closing a zero-copy AF_XDP socket after a failed resume hangs
in napi_disable() with RTNL held / completes, then removing the XDP
program works; a runtime resume warns about RTNL in igb_write_rss_key()
/ doesn't (on 6.18 with the RSS key commits backported). Also a system
suspend right after a runtime resume (system sleep simulated by calling
the callbacks). The runtime suspend tests ran without patch 6, as QEMU's
82576 can't signal PME, and on 6.18, where a failed resume isn't
retried, unlike on net since 7.3. Each commit builds on net. Not tested:
real hardware and PME wake-up, a real system sleep, PCI error recovery,
a kernel with lockdep enabled. Not run under KASAN.

Pre-existing issues left for a follow-up: in the XSK queue disable and
enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
vector, a failed buffer reallocation leaves the queue half torn down, Rx
wakeups fail on a queue without a Tx ring, the queue disables aren't
flushed before the buffers are unmapped, and the XSK state isn't handled
during PCI error recovery, where changing the XDP program also opens the
device twice; a failed igb_open() at the end of igb_xdp_setup() leaves
the NAPIs disabled, as does a failed runtime resume for a later system
suspend; the MSI-X to MSI fallback leaves the other hardware queues
enabled, and with VFs it calls pci_disable_sriov(), which can take RTNL
while a runtime resume holds rpm_lock; and igb_save_cbs_params() and
igb_save_txtime_params() accept a queue index equal to the number of Tx
queues. igc has the same resume issues (see the notes) and also takes
RTNL when runtime suspending; its fixes will be sent separately.

Changes in v9:
- patch 2 (v8 patch 5) now comes before the XSK ring patch (v8 patch 2),
  which only handles the missing Tx ring with VFs (Sashiko)
- patch 2: new rpm_lock, with lockdep annotations, serializing XDP and
  XSK changes with the ring rebuild of a runtime resume (Sashiko); a
  system resume takes RTNL before rebuilding the rings
- patch 4: don't assert RTNL in igb_write_rss_key() on runtime resume;
  the work item checks whether resuming worked rather than __IGB_DOWN
  (Sashiko)
- patch 1: the retry work doesn't wake a device suspended meanwhile;
  patch 5: pool->dev instead of pool->umem->zc; patch 6: check
  pci_dev_run_wake() again when suspending (Sashiko)

Changes in v8:
- patch 3: merged with "igb: link queues to NAPIs under RTNL after runtime
  resume", so that no commit keeps one of the two assertions (Sashiko)
- patch 5 (v7 patch 6): only update the software state after a failed
  resume and leave PCI error recovery as it was, as v7 turned its double
  open into an out-of-bounds write; check unconfigured rings against the
  largest buffer they can get (Sashiko)
- new work items at the bottom of struct igb_adapter, comments (Sashiko)

The patch numbers below refer to the series of that version.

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

v8: https://lore.kernel.org/netdev/20261210153450.1913294-1-antonio@mandelbit.com/
v7: https://lore.kernel.org/netdev/20261202002317.3140591-1-antonio@mandelbit.com/
v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/

Antonio Quartulli (6):
  igb: don't wait for RTNL when runtime suspending
  igb: resume the device before changing XDP or XSK settings
  igb: don't touch rings that don't exist when disabling an XSK pool
  igb: fix RTNL assertions when resuming from runtime suspend
  igb: keep the stack's Rx queues that still have an XSK pool
  igb: only allow runtime PM if the device can wake up

 drivers/net/ethernet/intel/igb/igb.h         |   9 +
 drivers/net/ethernet/intel/igb/igb_ethtool.c |   6 +-
 drivers/net/ethernet/intel/igb/igb_main.c    | 244 ++++++++++++++++---
 drivers/net/ethernet/intel/igb/igb_xsk.c     |  44 +++-
 4 files changed, 252 insertions(+), 51 deletions(-)

-- 
2.56.1

