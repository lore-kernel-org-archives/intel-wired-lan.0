Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71066606A681
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8TIptOuT;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=nPK2JfYN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5538C41008;
	Thu, 17 Dec 2026 15:49:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ibfL8wK_0mbY; Thu, 17 Dec 2026 15:49:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E604F4111A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522563;
	b=RlJCz+3ZU9Clavi3ADLnB2U7GFWnhOmq87hIzdrE5ClaeQi7sxTF5zSQ5Ja5yVUWbUfd
	 cxDUxRRvNTWSAD4Vn2UNARghLS4jtOcW2UDO5yseVjPDCnrKOH+Ll6XwHtF9P0NM6NyPZ
	 z2xkMG1LWaJuMExGCkp7T3uuLLJHtrJSYhS4Xi+3w0M+I1oXjP9p1xVmMB3FM3WyobrMA
	 WDEyBBBLv7A4Tp85CC23A4McVx7PUWpsrz4xaFVCLL1htuS5GqnhfraYd0f5bWxHL24EF
	 B7g1MBVrf0+Qr/JSGPNHewFjBggBYDn5CpyAM/vcCL+Ft9mjigUYATEc3Gf+wSOe68Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jFtZbyyboEwDjxkFNG+2KeonVrpfjXq15gUpgNs/rSI=;
	b=MOjRvYVRLcdJJkTpaKIXEwikFAG34j00BjGwo6BdEHAq4zgpF7q3mUD+FF+grpsBcI4v
	 FMjXRsUQxV5LYpjx/MQiqhQOmo5gj4db+yHrj3m7eED0lZI/3Co+c5AZTk5D/s6sMEqqn
	 jEhsZm4oD/Fi3bZCmqIXfXhxXKpIVXmDKP3v+ji8KARI9ZVcut/NddChRJuzTqf/xQfe8
	 b22E2WbmSomnttqE8QEvP0S5yjJKM+QfVx+btNj7SvrWRZ/GIbvprIoUmF4Wi+uZ1KLSY
	 pYAUtfxOuOj2TzYVbE4/kshETCJAPMXftzJ4T6gGl4LsQzgBAvfjkV0V4fOstyEFw+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797522562;
	bh=jFtZbyyboEwDjxkFNG+2KeonVrpfjXq15gUpgNs/rSI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=8TIptOuTjqICGlRe0J4epfBt8c8gseSwovMOV28fn5biO4BP1aFx2jHW1VrusHCwX
	 GWZpWVEwFwcxzPLgp5KkCHSrO8qqDDwLLMEJulylZKzwHwLykUD/DM+BZHlwi3MgQ3
	 RdvnTko8KsqMJn/lhFQKSdiGwKDuHS9J2mqZabG3HYspoHUWpgyEz8RMIEuuRArsPD
	 AkIJ5lkIG80fvEyd1dM7GXlVFivr9JAwkdTdJ1YZzwwg7XI4nRCqI1bTc8a8yNSXFZ
	 7kHf9+e8W88ldoQmdmEnc2JvtS0Ew9TSNLURDoQF7LY64KeXffDq5K97fKDxFoRzU/
	 FS2FZWUK4m1jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E604F4111A;
	Thu, 17 Dec 2026 15:49:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA0D8111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A054760F39
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kCfRAlGZqmhX for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 15:49:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 657CA608A8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::107"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::107; helo=mout-b-107.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=nPK2JfYN
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org
 [IPv6:2001:67c:2050:102:465::107])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 657CA608A8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 15:49:18 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jqwFQ0S8Tz3xwj;
 Thu, 17 Dec 2026 16:49:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797522554;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=jFtZbyyboEwDjxkFNG+2KeonVrpfjXq15gUpgNs/rSI=;
 b=nPK2JfYN9oxqwLYuXhUnNjFrEnxUnueXPzyLE0GoYNPi371CEh65pp8lMS4d0Q7OCkz4vk
 momPk0UeLweT6G8DsPyLufR/HSySVcpuCXY7jUHIjPPhTWm3ZEl5LYn2URIjwenvFWVCvK
 4jSFPWWMNabtPuJfBKAU0nJpyOPWJFf7oh/pXr+JEyY2XmyevQSP2oO4iEOck1HddtNYB0
 OM+HF8qhr7ednBUpzW+bglGo/Z4WxH5pwwdCJfpPeJhJKR4x6H48446tkiyasEdcUvgTaA
 cImjXnCI2SrZUwg9MTiwfXvcTplLJqoLd1gqEkTxN11wn+pXkGCGWpY/cX6ANQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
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
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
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
Subject: [PATCH net v10 0/5] igb: fix runtime PM resume issues
Date: Thu, 17 Dec 2026 16:49:02 +0100
Message-ID: <20261217154909.2455384-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqwFQ0S8Tz3xwj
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igb can be runtime suspended when the link goes down (with power/control
set to auto). XDP and XSK changes race with a resume or follow a failed
one (patch 1), resuming calls functions that need RTNL without holding
it (patch 3), and devices that can't signal a wake-up are suspended
anyway, so their port stays down when the link comes back (patch 5).

Patch 2 fixes the XSK pool disable path when the device has fewer Tx
rings than the stack has queues (with VFs on 82576); patch 4 keeps the
stack's Rx queues while they still have a zero-copy pool, so that it can
still be disabled.

Patch 1 adds a mutex, rpm_lock, held by a runtime resume while it
rebuilds the rings and by igb_xdp(), which uses them: a runtime resume
can't take RTNL, and a failed one can be retried without it. The lock
order (RTNL, then rpm_lock) is documented in struct igb_adapter, and
igb_xdp_setup() and igb_xsk_pool_setup() assert both locks.

Tested with the 82576 emulated by QEMU, with test-only hooks to make the
open fail on resume, to force MSI with a single queue on resume and to
call the system sleep callbacks. Without/with this series: closing a
zero-copy AF_XDP socket after a failed resume hangs in napi_disable()
with RTNL held / completes, then removing the XDP program works; a
runtime resume warns about RTNL in igb_write_rss_key() / doesn't (on
6.18 with the RSS key commits backported). Also a system suspend right
after a runtime resume. The runtime suspend tests ran without patch 5,
as QEMU's 82576 can't signal PME, and on 6.18, where a failed resume
isn't retried, unlike on net since 7.3. Each commit builds on net. Not
tested: real hardware and PME wake-up, a real system sleep, PCI error
recovery, a kernel with lockdep enabled. Not run under KASAN.

Left for a runtime PM rework in net-next: igb's runtime suspend frees
the rings and its runtime resume rebuilds them, so the suspend takes
RTNL and can deadlock with an RTNL holder that resumes the device, e.g.
ethtool (since 9474933caf21), and a runtime resume that falls back from
MSI-X with VFs calls pci_disable_sriov(), which takes RTNL, against the
same RTNL holders, and in a narrow case against igb_xdp() holding RTNL
and waiting for rpm_lock. A system resume also rebuilds the rings
without RTNL.

Other pre-existing issues left for a follow-up: in the XSK queue disable
and enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
vector, a failed buffer reallocation leaves the queue half torn down, Rx
wakeups fail on a queue without a Tx ring, the queue disables aren't
flushed before the buffers are unmapped, and the XSK state isn't handled
during PCI error recovery, where changing the XDP program also opens the
device twice; a failed igb_open() at the end of igb_xdp_setup() leaves
the NAPIs disabled, as does a failed runtime resume for a later system
suspend; the MSI-X to MSI fallback leaves the other hardware queues
enabled; and igb_save_cbs_params() and igb_save_txtime_params() accept a
queue index equal to the number of Tx queues. igc has the same resume
issues (see the notes); its fixes will be sent separately.

Changes in v10:
- dropped "igb: don't wait for RTNL when runtime suspending": the RTNL vs
  runtime PM deadlocks need a runtime PM rework (Jedrzej)
- patch 1 (v9 patch 2): a system resume takes RTNL only around the open
  again; check the frame size when there are no rings (Sashiko)
- patch 3 (v9 patch 4): the work item resumes the device before taking
  RTNL, and only links the NAPIs if the device isn't down (Sashiko)
- Jedrzej's Reviewed-by on patches 2, 4 and 5

The patch numbers below refer to the series of that version.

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

v9: https://lore.kernel.org/netdev/20261216102346.2580138-1-antonio@mandelbit.com/
v8: https://lore.kernel.org/netdev/20261210153450.1913294-1-antonio@mandelbit.com/
v7: https://lore.kernel.org/netdev/20261202002317.3140591-1-antonio@mandelbit.com/
v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/

Antonio Quartulli (5):
  igb: resume the device before changing XDP or XSK settings
  igb: don't touch rings that don't exist when disabling an XSK pool
  igb: fix RTNL assertions when resuming from runtime suspend
  igb: keep the stack's Rx queues that still have an XSK pool
  igb: only allow runtime PM if the device can wake up

 drivers/net/ethernet/intel/igb/igb.h         |   8 +
 drivers/net/ethernet/intel/igb/igb_ethtool.c |   6 +-
 drivers/net/ethernet/intel/igb/igb_main.c    | 249 +++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c     |  44 +++-
 4 files changed, 242 insertions(+), 65 deletions(-)

-- 
2.56.1

