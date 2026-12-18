Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88744606A332
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rWOgjN8r;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzJHqLpj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6066240EE6;
	Fri, 18 Dec 2026 16:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3P-JEX4_R1-R; Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B314E40CB0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610711;
	b=NnJl/kBtDuOuTpDdXxeRLTT1RMOKClSlV5jJMBjWkzsaDhks3SV5RQ73++UZNrRLxWLA
	 RybzpWTvWR3TZfN02L/PqJQ/TMitgWZodLnwfD7wgLUsRRsJpvrenF1kCWs9OBJ9RgKxe
	 KJ+SX4RTW1chrI0sNdjahBUz8ALBQSSyxAOKoI6wC5JNJFjycw3V4yc80JLpwFvyUsixK
	 VkrzOlcgsngDv11P3UOwVag+FQcnyLZNqet8UEB+Tiv2G91IPT+LHsoqnPsF4fVD0TD35
	 OiCflN91wSMWFGMHiE04jNpHY8ZSCg50k6m8RmMlWigYJTaUSyrze8h0EKKIKQMMAtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oLJiGd+VuLPjzoJFh3LO56t94d/5rlrxL8TkKYwACa8=;
	b=ZmdV46+nZgEf9joO2c5NlU/oMUdxFeCZIm8q0LSHpFldGSQ+9PIiaxtH/PCi2qBrpQ6C
	 XHNockxuk2+N9plulBF6RpzmECxoKvd7WBKeKiyciRrmnH9zex1erCqb0z67jvAou+WoE
	 jpzVSHG0XwFdlWk0vkcIM0BhQMYZgawIFhLyUOwiQAYlReuu3HfC2IBkRWNcyb1wi8NKA
	 eTA/TihdLR1pa0fxn2jAvb6XJAkSXadLpgJVEmlatjTMLvrWv1fciW7zCzKRUVZDJUrl1
	 RL9okEWEnh3o9SXItK+CKi891eevk5SUG0hIxWiR/e9PnjnM4zEOe91DmeFHMwnkHVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610711;
	bh=oLJiGd+VuLPjzoJFh3LO56t94d/5rlrxL8TkKYwACa8=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rWOgjN8rLnXJ+6j+LMQj7z/Bhm9vvJo/XFxb9ikmjP73XGIcLU9G0PCxlnkwnITA3
	 Ye3JWEcJTiqhoP9MLrCQW1r0j4TTpFXNMGJ5XndxP6ofWfz/nQx3nW8vPubZ4w8VS+
	 Z5mFx5uGoij3FldIfXE0xIrFZ3gYkMGWDDH8fAiV/9yhPzdcADPOOOoJ+8hmTCvQdl
	 e1s+F5+WZWlmyKGo6KgcR+yzZsEY9g0HmZ8ioMpGVd0j1LIgBu0Vu4NsNIpRXw82Ut
	 G5svZvVQt9n1amaSkLylCjwETdZcNNpl7PeFS2FIE9dBEnQFfkbNCCM7lFUIxSwA7V
	 gNc8B3VU9+HUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B314E40CB0;
	Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C4B2E2A8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A8E22402A4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1uOyxG0vz0Yk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 03:36:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D1124400CE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com;
 envelope-from=3pqokaw0kaiu0j2qxmy0r7jwtpxxpun.lxv@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=AzJHqLpj
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com
 [IPv6:2607:f8b0:4864:20::645])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D1124400CE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:31 +0000 (UTC)
Received: by mail-pl1-x645.google.com with SMTP id
 d9443c01a7336-2f0e3ffabe0so19857145ad.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797564991; x=1798169791; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oLJiGd+VuLPjzoJFh3LO56t94d/5rlrxL8TkKYwACa8=;
 b=AzJHqLpjsGqpsW4oyTIcNfVvofRW+bvH2JtnCOa2ey1Hg1Q15a2RnyN6X/YVmEuJ7n
 HYIDJPaALOwSC/t4lsykB/LQyTb7cPpVYyIh/ZfVYPwwcAxdS474ncH1WokDDu7s2BZg
 gPFSvL8S/o7u4CVqM7IrwUV1tqCNWoccrREWbiAYvlcnRg3mdY3qthVgmRbc//HOHn+g
 jWUxD+VQPKGS3TQElPPkwYaROe0Df5CirOPlZs+weQfNhiMM+aR/jFSA99isZvCpcLxt
 jCMjgfOp5b4/Ur8f2pPWXuQ445qbzKxBT5snpxbyQ+ISQT14wFJwkfUjFrP5WYY6aqJW
 SO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797564991; x=1798169791;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oLJiGd+VuLPjzoJFh3LO56t94d/5rlrxL8TkKYwACa8=;
 b=AVVpSiuuYvybJX9nOUyrFxeaLQE+q6379xFvWzxNGON7oGtAiNvzDYFWlAPmlzcHIK
 4EVGiutWlXgekpr3uGEj3ueonwE7F1PWYLvFdm1yYhA9RBK9KmTFDIf1CF1e0aA754GT
 +kqGNyy2ES6cUFvttRIlKVwUVyHttuz/MnRiDmVxzuZ3D9UEK8PCRg6+kVYsJrHBMXbJ
 ikyGfWzqjwkPbVvwRcOLmZ2SuGDWyLNZrZEi67Hx6yMWTugdM5dh9+w8//dURcjb2fnU
 Zg/h/gDFonQ8ad6ikHJ6mgP6sI+xbkylHuXrJGHrcwuyZQeH96P9FS9ZL2hir3K6fGAS
 PNPw==
X-Forwarded-Encrypted: i=1;
 AL+hErHLYjs0STRL8Nq3fZdtGBsn42RqO7rbKRx2h5duiuKDVBomuB308cNTRxz+WAgMD7LMw6eCtUmf0PQQ8jYFixc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHrT5xtcoqOEerBNl/zCWRmOFvVQICqZIjQIa46mdFK8xhumkXd
 WqrUspO6txnbme+VMwhigdkQ1CIybrQ6XAiOVCYqSWbqGmFLjfKtxmULfBnxlzru+x7/7v94fvE
 Kk/3Woomt/rr/7V/dgsKK/juldWyuvD6dSA==
X-Received: from plhz6.prod.google.com ([2002:a17:902:d9c6:b0:2f5:3761:ec9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:288:b0:2ef:f37c:722 with SMTP id
 d9443c01a7336-2f56b51e889mr9705125ad.17.1797564990753; 
 Thu, 17 Dec 2026 19:36:30 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:26 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-2-rathodpriyank@google.com>
Subject: [PATCH 1/4] PCI/ERR: Don't hold pci_bus_sem across recovery callbacks
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
 "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:18:28 +0000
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcie_do_recovery() calls pci_walk_bridge() for each recovery step, which
holds pci_bus_sem for reading while the callbacks acquire device_lock()
and call into drivers.  Paths that add or remove SR-IOV VFs acquire these
locks in the opposite order: sriov_numvfs_store() and a PF driver's
->remove() hold device_lock() on the PF and then call pci_device_add()
(via pci_iov_add_virtfn()) or pci_destroy_dev(), which take pci_bus_sem
for writing.  This can deadlock:

  recovery                       sriov_numvfs_store() / PF ->remove()
  --------                       ------------------------------------
  down_read(pci_bus_sem)
                                 device_lock(PF)
                                 down_write(pci_bus_sem)   <- waits
  device_lock(PF)   <- waits

lockdep does not see this because device_lock() is not validated.  A PF
driver that enables or disables VFs from its error handlers deadlocks
even on its own, as it takes pci_bus_sem for writing while the same
thread holds it for reading.

Collect the affected devices once, holding a reference on each, under
pci_bus_sem, and run all recovery steps on that snapshot without
pci_bus_sem, in the same order as before, so a PF is still visited before
its VFs:

- Switch e1000_io_slot_reset() and igc_io_slot_reset() -- the only two
  callers of pci_disable_link_state_locked() in the tree -- to the
  unlocked variants (e1000e_disable_aspm() and pci_disable_link_state()),
  drop the now-unused e1000e_disable_aspm_locked() helper, and remove
  the dead pci_disable_link_state_locked() export and helper wrapper,
  since pci_bus_sem is no longer held across recovery callbacks.
- Pair stores to ->subordinate in pci_alloc_child_bus() and
  pci_remove_bus_device() with WRITE_ONCE(), and validate subordinate
  buses under pci_bus_sem by checking that the READ_ONCE() pointer is
  still linked on the parent bus's ->children list with
  child->self == dev (preventing UAF and slab address reuse in
  pci_ers_subordinate_locked(), __pci_walk_bus(), __pci_walk_bus_vfs(),
  and __pci_walk_bus_reverse()).  Reject removed devices
  (PCI_DEV_REMOVED), unadded/removing bridges with a NULL subordinate,
  and unlinked subordinate buses with -ENODEV, aborting recovery with
  PCI_ERS_RESULT_DISCONNECT while still clearing sticky native AER /
  PCI_EXP_DEVSTA status on @dev if @dev itself is not marked
  PCI_DEV_REMOVED (e.g. a live bridge mid-enumeration).  Live added
  bridges with a NULL subordinate (e.g. bus-number exhaustion) still
  fall back to bridge itself so port-local recovery and status clearing
  run as before.
- Use a 32-entry inline array in struct pci_ers_devs for the common case
  so small hierarchies require no allocation and never sleep under
  pci_bus_sem.  For larger hierarchies, drop pci_bus_sem around a
  memalloc_noio-scoped kvmalloc_array() (without __GFP_NOFAIL) and retry
  if the device count grew in the meantime.  If that allocation fails,
  clear native AER error status on @dev, fall back to a zero-allocation
  sorted-BDF batch walk (pci_ers_fail_oom()) that transitions devices to
  pci_channel_io_frozen on fatal errors and runs
  report_perm_failure_detected() without holding pci_bus_sem, leave DPC
  contained without resetting, and return PCI_ERS_RESULT_DISCONNECT (so
  EDR reports EDR_OST_FAILED).
- In the callbacks, skip devices removed since they were collected by
  checking PCI_DEV_REMOVED with device_lock() held (pci_destroy_dev()
  sets it before device_del()).  If every collected device in a
  non-empty snapshot was removed before a recovery step runs, force
  PCI_ERS_RESULT_DISCONNECT without jumping past the frozen-state reset
  block -- so reset_subordinates() still runs on a live bridge when
  state is pci_channel_io_frozen to release DPC containment, while
  re-checking pci_ers_subordinate_locked(bridge) before resetting --
  rather than promoting status to PCI_ERS_RESULT_RECOVERED or resetting
  a removed bridge, while still allowing a PF that disables its own VFs
  during error_detected() to recover.
- Clear native AER status on both the success and failure paths under
  pci_bus_sem via pci_ers_clear_aer_status() (avoiding device_lock() on
  @dev, which would AB-BA deadlock against pcie_portdrv_remove() ->
  synchronize_irq() when @dev is a Port in its own AER/DPC IRQ thread),
  checking PCI_DEV_REMOVED and pci_dev_is_disconnected() so config
  accesses cannot race with pci_remove_bus() / ECAM teardown or
  sriov_disable(), and resuming @dev outside pci_bus_sem when
  pci_ers_get_devs() failed before pci_ers_pm_get() ran.

Fixes: 17530e71e016 ("PCI: Protect pci_driver->sriov_configure() usage with device_lock()")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c |  40 +-
 drivers/net/ethernet/intel/igc/igc_main.c  |   2 +-
 drivers/pci/bus.c                          |  44 +-
 drivers/pci/pcie/aspm.c                    |  39 +-
 drivers/pci/pcie/err.c                     | 470 ++++++++++++++++++---
 drivers/pci/probe.c                        |   2 +-
 drivers/pci/remove.c                       |   2 +-
 include/linux/pci.h                        |   3 -
 8 files changed, 462 insertions(+), 140 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..340d46b38add 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -6800,14 +6800,13 @@ static int __e1000_shutdown(struct pci_dev *pdev, bool runtime)
 }
 
 /**
- * __e1000e_disable_aspm - Disable ASPM states
+ * e1000e_disable_aspm - Disable ASPM states
  * @pdev: pointer to PCI device struct
  * @state: bit-mask of ASPM states to disable
- * @locked: indication if this context holds pci_bus_sem locked.
  *
  * Some devices *must* have certain ASPM states disabled per hardware errata.
- **/
-static void __e1000e_disable_aspm(struct pci_dev *pdev, u16 state, int locked)
+ */
+static void e1000e_disable_aspm(struct pci_dev *pdev, u16 state)
 {
 	struct pci_dev *parent = pdev->bus->self;
 	u16 aspm_dis_mask = 0;
@@ -6846,10 +6845,7 @@ static void __e1000e_disable_aspm(struct pci_dev *pdev, u16 state, int locked)
 		 "L1" : "");
 
 #ifdef CONFIG_PCIEASPM
-	if (locked)
-		pci_disable_link_state_locked(pdev, state);
-	else
-		pci_disable_link_state(pdev, state);
+	pci_disable_link_state(pdev, state);
 
 	/* Double-check ASPM control.  If not disabled by the above, the
 	 * BIOS is preventing that from happening (or CONFIG_PCIEASPM is
@@ -6872,32 +6868,6 @@ static void __e1000e_disable_aspm(struct pci_dev *pdev, u16 state, int locked)
 					   aspm_dis_mask);
 }
 
-/**
- * e1000e_disable_aspm - Disable ASPM states.
- * @pdev: pointer to PCI device struct
- * @state: bit-mask of ASPM states to disable
- *
- * This function acquires the pci_bus_sem!
- * Some devices *must* have certain ASPM states disabled per hardware errata.
- **/
-static void e1000e_disable_aspm(struct pci_dev *pdev, u16 state)
-{
-	__e1000e_disable_aspm(pdev, state, 0);
-}
-
-/**
- * e1000e_disable_aspm_locked - Disable ASPM states.
- * @pdev: pointer to PCI device struct
- * @state: bit-mask of ASPM states to disable
- *
- * This function must be called with pci_bus_sem acquired!
- * Some devices *must* have certain ASPM states disabled per hardware errata.
- **/
-static void e1000e_disable_aspm_locked(struct pci_dev *pdev, u16 state)
-{
-	__e1000e_disable_aspm(pdev, state, 1);
-}
-
 static int e1000e_pm_thaw(struct device *dev)
 {
 	struct net_device *netdev = dev_get_drvdata(dev);
@@ -7207,7 +7177,7 @@ static pci_ers_result_t e1000_io_slot_reset(struct pci_dev *pdev)
 	if (adapter->flags2 & FLAG2_DISABLE_ASPM_L1)
 		aspm_disable_flag |= PCIE_LINK_STATE_L1;
 	if (aspm_disable_flag)
-		e1000e_disable_aspm_locked(pdev, aspm_disable_flag);
+		e1000e_disable_aspm(pdev, aspm_disable_flag);
 
 	err = pci_enable_device_mem(pdev);
 	if (err) {
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..95b361aee948 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -7689,7 +7689,7 @@ static pci_ers_result_t igc_io_slot_reset(struct pci_dev *pdev)
 		pci_enable_wake(pdev, PCI_D3cold, 0);
 
 		if (igc_is_device_id_i226(hw))
-			pci_disable_link_state_locked(pdev, PCIE_LINK_STATE_L1_2);
+			pci_disable_link_state(pdev, PCIE_LINK_STATE_L1_2);
 
 		/* In case of PCI error, adapter loses its HW address
 		 * so we should re-assign it here.
diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index ad72aecd4d37..cba6e8d32515 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -406,6 +406,29 @@ void pci_bus_add_devices(const struct pci_bus *bus)
 }
 EXPORT_SYMBOL(pci_bus_add_devices);
 
+/*
+ * Return @dev's subordinate bus only if it is still linked on @top->children
+ * and still owned by @dev, guarding against concurrent pci_remove_bus() UAF
+ * and slab address reuse.  Must be called with pci_bus_sem held.
+ */
+static struct pci_bus *pci_dev_subordinate_locked(struct pci_bus *top,
+						  struct pci_dev *dev)
+{
+	struct pci_bus *bus = READ_ONCE(dev->subordinate);
+	struct pci_bus *child;
+
+	lockdep_assert_held(&pci_bus_sem);
+
+	if (!bus)
+		return NULL;
+
+	list_for_each_entry(child, &top->children, node)
+		if (child == bus && child->self == dev)
+			return bus;
+
+	return NULL;
+}
+
 static int __pci_walk_bus(struct pci_bus *top, int (*cb)(struct pci_dev *, void *),
 			  void *userdata)
 {
@@ -413,11 +436,14 @@ static int __pci_walk_bus(struct pci_bus *top, int (*cb)(struct pci_dev *, void
 	int ret = 0;
 
 	list_for_each_entry(dev, &top->devices, bus_list) {
+		struct pci_bus *sub;
+
 		ret = cb(dev, userdata);
 		if (ret)
 			break;
-		if (dev->subordinate) {
-			ret = __pci_walk_bus(dev->subordinate, cb, userdata);
+		sub = pci_dev_subordinate_locked(top, dev);
+		if (sub) {
+			ret = __pci_walk_bus(sub, cb, userdata);
 			if (ret)
 				break;
 		}
@@ -441,11 +467,14 @@ static int __pci_walk_bus_vfs(struct pci_bus *top,
 	int ret;
 
 	list_for_each_entry(dev, &top->devices, bus_list) {
+		struct pci_bus *sub;
+
 		ret = cb(dev, userdata);
 		if (ret)
 			return ret;
-		if (dev->subordinate) {
-			ret = __pci_walk_bus_vfs(dev->subordinate, cb, userdata);
+		sub = pci_dev_subordinate_locked(top, dev);
+		if (sub) {
+			ret = __pci_walk_bus_vfs(sub, cb, userdata);
 			if (ret)
 				return ret;
 		}
@@ -501,9 +530,10 @@ static int __pci_walk_bus_reverse(struct pci_bus *top,
 	int ret = 0;
 
 	list_for_each_entry_reverse(dev, &top->devices, bus_list) {
-		if (dev->subordinate) {
-			ret = __pci_walk_bus_reverse(dev->subordinate, cb,
-						     userdata);
+		struct pci_bus *sub = pci_dev_subordinate_locked(top, dev);
+
+		if (sub) {
+			ret = __pci_walk_bus_reverse(sub, cb, userdata);
 			if (ret)
 				break;
 		}
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..e40a2367f5e0 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1496,7 +1496,16 @@ static u8 pci_calc_aspm_enable_mask(int state)
 	return state;
 }
 
-static int __pci_disable_link_state(struct pci_dev *pdev, int state, bool locked)
+/**
+ * pci_disable_link_state - Disable device's link state
+ * @pdev: PCI device
+ * @state: ASPM link state to disable
+ *
+ * Disable device's link state so the link will never enter specific states.
+ *
+ * Return: 0 or a negative errno
+ */
+int pci_disable_link_state(struct pci_dev *pdev, int state)
 {
 	struct pcie_link_state *link = pcie_aspm_get_link(pdev);
 
@@ -1522,8 +1531,7 @@ static int __pci_disable_link_state(struct pci_dev *pdev, int state, bool locked
 	if (aspm_disabled)
 		pci_warn(pdev, "OS doesn't have ASPM control, disabling ASPM anyway\n");
 
-	if (!locked)
-		down_read(&pci_bus_sem);
+	down_read(&pci_bus_sem);
 	mutex_lock(&aspm_lock);
 	link->aspm_disable |= pci_calc_aspm_disable_mask(state);
 	pcie_config_aspm_link(link, policy_to_aspm_state(link));
@@ -1532,33 +1540,10 @@ static int __pci_disable_link_state(struct pci_dev *pdev, int state, bool locked
 		link->clkpm_disable = 1;
 	pcie_set_clkpm(link, policy_to_clkpm_state(link));
 	mutex_unlock(&aspm_lock);
-	if (!locked)
-		up_read(&pci_bus_sem);
+	up_read(&pci_bus_sem);
 
 	return 0;
 }
-
-int pci_disable_link_state_locked(struct pci_dev *pdev, int state)
-{
-	lockdep_assert_held_read(&pci_bus_sem);
-
-	return __pci_disable_link_state(pdev, state, true);
-}
-EXPORT_SYMBOL(pci_disable_link_state_locked);
-
-/**
- * pci_disable_link_state - Disable device's link state
- * @pdev: PCI device
- * @state: ASPM link state to disable
- *
- * Disable device's link state so the link will never enter specific states.
- *
- * Return: 0 or a negative errno
- */
-int pci_disable_link_state(struct pci_dev *pdev, int state)
-{
-	return __pci_disable_link_state(pdev, state, false);
-}
 EXPORT_SYMBOL(pci_disable_link_state);
 
 static int __pci_enable_link_state(struct pci_dev *pdev, int state, bool locked)
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index a450146fb285..81268b445b58 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -18,6 +18,9 @@
 #include <linux/kernel.h>
 #include <linux/errno.h>
 #include <linux/aer.h>
+#include <linux/sched/mm.h>
+#include <linux/slab.h>
+#include <linux/string.h>
 #include "portdrv.h"
 #include "../pci.h"
 
@@ -25,6 +28,19 @@
 				 PCI_EXP_DEVSTA_FED | \
 				 PCI_EXP_DEVSTA_URD)
 
+/*
+ * Recovery runs on devices collected beforehand, so skip those removed in the
+ * meantime.  pci_destroy_dev() sets PCI_DEV_REMOVED before device_del(), which
+ * needs device_lock(), so a device found not removed with device_lock() held
+ * stays registered until device_lock() is released.
+ */
+static bool pci_ers_dev_removed(struct pci_dev *dev)
+{
+	device_lock_assert(&dev->dev);
+
+	return test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
+}
+
 static pci_ers_result_t merge_result(enum pci_ers_result orig,
 				  enum pci_ers_result new)
 {
@@ -50,15 +66,25 @@ static pci_ers_result_t merge_result(enum pci_ers_result orig,
 	return orig;
 }
 
+struct pci_ers_report {
+	pci_ers_result_t result;
+	bool any_present;
+};
+
 static int report_error_detected(struct pci_dev *dev,
 				 pci_channel_state_t state,
-				 enum pci_ers_result *result)
+				 struct pci_ers_report *rep)
 {
 	struct pci_driver *pdrv;
 	pci_ers_result_t vote;
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev)) {
+		device_unlock(&dev->dev);
+		return 0;
+	}
+	rep->any_present = true;
 	pdrv = dev->driver;
 	if (pci_dev_is_disconnected(dev)) {
 		vote = PCI_ERS_RESULT_DISCONNECT;
@@ -85,23 +111,11 @@ static int report_error_detected(struct pci_dev *dev,
 		vote = err_handler->error_detected(dev, state);
 	}
 	pci_uevent_ers(dev, vote);
-	*result = merge_result(*result, vote);
+	rep->result = merge_result(rep->result, vote);
 	device_unlock(&dev->dev);
 	return 0;
 }
 
-static int pci_pm_runtime_get_sync(struct pci_dev *pdev, void *data)
-{
-	pm_runtime_get_sync(&pdev->dev);
-	return 0;
-}
-
-static int pci_pm_runtime_put(struct pci_dev *pdev, void *data)
-{
-	pm_runtime_put(&pdev->dev);
-	return 0;
-}
-
 static int report_frozen_detected(struct pci_dev *dev, void *data)
 {
 	return report_error_detected(dev, pci_channel_io_frozen, data);
@@ -118,6 +132,8 @@ static int report_perm_failure_detected(struct pci_dev *dev, void *data)
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev))
+		goto unlock;
 	pdrv = dev->driver;
 	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->error_detected)
 		goto out;
@@ -126,6 +142,7 @@ static int report_perm_failure_detected(struct pci_dev *dev, void *data)
 	err_handler->error_detected(dev, pci_channel_io_perm_failure);
 out:
 	pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
+unlock:
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -133,17 +150,21 @@ static int report_perm_failure_detected(struct pci_dev *dev, void *data)
 static int report_mmio_enabled(struct pci_dev *dev, void *data)
 {
 	struct pci_driver *pdrv;
-	pci_ers_result_t vote, *result = data;
+	struct pci_ers_report *rep = data;
+	pci_ers_result_t vote;
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev))
+		goto out;
+	rep->any_present = true;
 	pdrv = dev->driver;
 	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->mmio_enabled)
 		goto out;
 
 	err_handler = pdrv->err_handler;
 	vote = err_handler->mmio_enabled(dev);
-	*result = merge_result(*result, vote);
+	rep->result = merge_result(rep->result, vote);
 out:
 	device_unlock(&dev->dev);
 	return 0;
@@ -152,10 +173,14 @@ static int report_mmio_enabled(struct pci_dev *dev, void *data)
 static int report_slot_reset(struct pci_dev *dev, void *data)
 {
 	struct pci_driver *pdrv;
-	pci_ers_result_t vote, *result = data;
+	struct pci_ers_report *rep = data;
+	pci_ers_result_t vote;
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev))
+		goto out;
+	rep->any_present = true;
 	pdrv = dev->driver;
 	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
 	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->slot_reset)
@@ -163,7 +188,7 @@ static int report_slot_reset(struct pci_dev *dev, void *data)
 
 	err_handler = pdrv->err_handler;
 	vote = err_handler->slot_reset(dev);
-	*result = merge_result(*result, vote);
+	rep->result = merge_result(rep->result, vote);
 out:
 	device_unlock(&dev->dev);
 	return 0;
@@ -175,6 +200,8 @@ static int report_resume(struct pci_dev *dev, void *data)
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
+	if (pci_ers_dev_removed(dev))
+		goto unlock;
 	pdrv = dev->driver;
 	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
 	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
@@ -184,41 +211,327 @@ static int report_resume(struct pci_dev *dev, void *data)
 	err_handler->resume(dev);
 out:
 	pci_uevent_ers(dev, PCI_ERS_RESULT_RECOVERED);
+unlock:
 	device_unlock(&dev->dev);
 	return 0;
 }
 
-/**
- * pci_walk_bridge - walk bridges potentially AER affected
- * @bridge:	bridge which may be a Port, an RCEC, or an RCiEP
- * @cb:		callback to be called for each device found
- * @userdata:	arbitrary pointer to be passed to callback
- *
- * If the device provided is a bridge, walk the subordinate bus, including
- * any bridged devices on buses under this bus.  Call the provided callback
- * on each device found.
- *
- * If the device provided has no subordinate bus, e.g., an RCEC or RCiEP,
- * call the callback on the device itself.
+#define PCI_ERS_INLINE_DEVS	32
+
+/* Devices potentially affected by an error, each with a reference held */
+struct pci_ers_devs {
+	struct pci_dev **devs;
+	unsigned int nr;
+	unsigned int max;
+	struct pci_dev *inline_devs[PCI_ERS_INLINE_DEVS];
+};
+
+static int pci_ers_count_dev(struct pci_dev *dev, void *data)
+{
+	unsigned int *count = data;
+
+	(*count)++;
+	return 0;
+}
+
+static int pci_ers_add_dev(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_devs *ed = data;
+
+	if (WARN_ON_ONCE(ed->nr == ed->max))
+		return 1;
+
+	ed->devs[ed->nr++] = pci_dev_get(dev);
+	return 0;
+}
+
+/*
+ * Call @cb on each device on @bridge's subordinate bus @bus and below, or on
+ * @bridge itself if it has no subordinate bus, e.g. an RCEC or RCiEP.  Must
+ * be called with pci_bus_sem held.
  */
-static void pci_walk_bridge(struct pci_dev *bridge,
-			    int (*cb)(struct pci_dev *, void *),
-			    void *userdata)
+static void pci_walk_bridge_locked(struct pci_dev *bridge, struct pci_bus *bus,
+				   int (*cb)(struct pci_dev *, void *),
+				   void *userdata)
 {
-	if (bridge->subordinate)
-		pci_walk_bus(bridge->subordinate, cb, userdata);
+	if (bus)
+		pci_walk_bus_locked(bus, cb, userdata);
 	else
 		cb(bridge, userdata);
 }
 
+/*
+ * Return @bridge's subordinate bus, NULL if @bridge has no subordinate bus
+ * (e.g. an RCEC, RCiEP, or live bridge without a subordinate bus), or an error
+ * pointer if @bridge is removed, is an unadded/removing bridge with a NULL
+ * subordinate, or has a subordinate bus not linked on its parent's list of
+ * child buses with child->self == @bridge (guarding against UAF and slab
+ * address reuse).  pci_remove_bus() unlinks the bus with pci_bus_sem held for
+ * writing before unregistering it, so a linked bus stays valid until
+ * pci_bus_sem is released.  Must be called with pci_bus_sem held.
+ */
+static struct pci_bus *pci_ers_subordinate_locked(struct pci_dev *bridge)
+{
+	struct pci_bus *bus;
+	struct pci_bus *child;
+
+	if (test_bit(PCI_DEV_REMOVED, &bridge->priv_flags))
+		return ERR_PTR(-ENODEV);
+
+	bus = READ_ONCE(bridge->subordinate);
+	if (!bus) {
+		if (pci_is_bridge(bridge) && !pci_dev_is_added(bridge))
+			return ERR_PTR(-ENODEV);
+		return NULL;
+	}
+
+	list_for_each_entry(child, &bridge->bus->children, node)
+		if (child == bus && child->self == bridge)
+			return bus;
+
+	return ERR_PTR(-ENODEV);
+}
+
+/*
+ * Collect the devices affected by an error below @bridge, in walk order.
+ * Uses the inline array in @ed for small hierarchies to avoid allocating
+ * memory; for larger ones, drops pci_bus_sem around a NOIO allocation and
+ * retries if the device count grew in the meantime.
+ *
+ * Return: 0 on success, -ENODEV if @bridge or its subordinate bus is being
+ * added or removed, or -ENOMEM if memory allocation fails.
+ */
+static int pci_ers_get_devs(struct pci_dev *bridge, struct pci_ers_devs *ed)
+{
+	struct pci_dev **devs = ed->inline_devs;
+	unsigned int cap = ARRAY_SIZE(ed->inline_devs);
+	struct pci_bus *bus;
+	unsigned int count;
+
+	ed->devs = ed->inline_devs;
+	ed->nr = 0;
+	ed->max = 0;
+
+	for (;;) {
+		struct pci_dev **new_devs;
+		unsigned int new_cap;
+		unsigned int noio;
+
+		down_read(&pci_bus_sem);
+		bus = pci_ers_subordinate_locked(bridge);
+		if (IS_ERR(bus)) {
+			up_read(&pci_bus_sem);
+			if (devs != ed->inline_devs)
+				kvfree(devs);
+			return PTR_ERR(bus);
+		}
+
+		count = 0;
+		pci_walk_bridge_locked(bridge, bus, pci_ers_count_dev, &count);
+		if (count <= cap) {
+			if (count) {
+				ed->devs = devs;
+				ed->max = cap;
+				pci_walk_bridge_locked(bridge, bus,
+						       pci_ers_add_dev, ed);
+			}
+			up_read(&pci_bus_sem);
+			if (!count && devs != ed->inline_devs)
+				kvfree(devs);
+			return 0;
+		}
+		up_read(&pci_bus_sem);
+
+		if (devs != ed->inline_devs)
+			kvfree(devs);
+
+		/* Grow geometrically to avoid O(N) retry churn during SR-IOV enable. */
+		new_cap = cap <= UINT_MAX / 2 ? max(count, cap * 2) : count;
+
+		/* Reclaim may depend on I/O to an affected device. */
+		noio = memalloc_noio_save();
+		new_devs = kvmalloc_array(new_cap, sizeof(*new_devs),
+					  GFP_KERNEL);
+		memalloc_noio_restore(noio);
+		if (!new_devs)
+			return -ENOMEM;
+
+		devs = new_devs;
+		cap = new_cap;
+	}
+}
+
+static void pci_ers_put_devs(struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		pci_dev_put(ed->devs[i]);
+	if (ed->devs != ed->inline_devs)
+		kvfree(ed->devs);
+}
+
+struct pci_ers_batch {
+	struct pci_dev *devs[PCI_ERS_INLINE_DEVS];
+	u16 bdfs[PCI_ERS_INLINE_DEVS];
+	unsigned int nr;
+	u32 min_bdf;
+};
+
+static int pci_ers_batch_add(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_batch *batch = data;
+	u16 bdf = pci_dev_id(dev);
+	unsigned int i;
+
+	if (bdf < batch->min_bdf)
+		return 0;
+
+	/* Keep the smallest PCI_ERS_INLINE_DEVS BDFs >= min_bdf, sorted. */
+	if (batch->nr == ARRAY_SIZE(batch->devs) &&
+	    bdf >= batch->bdfs[batch->nr - 1])
+		return 0;
+
+	for (i = 0; i < batch->nr; i++) {
+		if (bdf == batch->bdfs[i])
+			return 0;
+		if (bdf < batch->bdfs[i])
+			break;
+	}
+
+	if (batch->nr < ARRAY_SIZE(batch->devs))
+		batch->nr++;
+
+	if (i + 1 < batch->nr) {
+		memmove(&batch->bdfs[i + 1], &batch->bdfs[i],
+			(batch->nr - 1 - i) * sizeof(batch->bdfs[0]));
+		memmove(&batch->devs[i + 1], &batch->devs[i],
+			(batch->nr - 1 - i) * sizeof(batch->devs[0]));
+	}
+	batch->bdfs[i] = bdf;
+	batch->devs[i] = dev;
+
+	return 0;
+}
+
+/*
+ * Zero-allocation fallback when pci_ers_get_devs() fails with -ENOMEM on a
+ * large hierarchy: walk @bridge in sorted-BDF batches of up to
+ * PCI_ERS_INLINE_DEVS devices, drop pci_bus_sem between batches, freeze
+ * devices on fatal errors, and notify drivers of permanent failure.
+ */
+static noinline void pci_ers_fail_oom(struct pci_dev *bridge,
+				      pci_channel_state_t state)
+{
+	struct pci_ers_batch batch;
+	struct pci_bus *bus;
+	unsigned int i;
+
+	batch.min_bdf = 0;
+
+	for (;;) {
+		batch.nr = 0;
+
+		down_read(&pci_bus_sem);
+		bus = pci_ers_subordinate_locked(bridge);
+		if (!IS_ERR(bus)) {
+			pci_walk_bridge_locked(bridge, bus, pci_ers_batch_add,
+					       &batch);
+			for (i = 0; i < batch.nr; i++)
+				pci_dev_get(batch.devs[i]);
+		}
+		up_read(&pci_bus_sem);
+
+		if (!batch.nr)
+			break;
+
+		for (i = 0; i < batch.nr; i++) {
+			if (state == pci_channel_io_frozen)
+				pci_dev_set_io_state(batch.devs[i],
+						     pci_channel_io_frozen);
+			report_perm_failure_detected(batch.devs[i], NULL);
+			pci_dev_put(batch.devs[i]);
+		}
+
+		batch.min_bdf = (u32)batch.bdfs[batch.nr - 1] + 1;
+		if (batch.min_bdf > 0xffff)
+			break;
+	}
+}
+
+/* Call @cb on each collected device, in walk order, without pci_bus_sem */
+static void pci_ers_walk(struct pci_ers_devs *ed,
+			 int (*cb)(struct pci_dev *, void *), void *userdata)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		cb(ed->devs[i], userdata);
+}
+
+/* Runtime PM references are taken and dropped on all collected devices */
+static void pci_ers_pm_get(struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		pm_runtime_get_sync(&ed->devs[i]->dev);
+}
+
+static void pci_ers_pm_put(struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		pm_runtime_put(&ed->devs[i]->dev);
+}
+
+/*
+ * Clear native AER status on @dev under pci_bus_sem without acquiring
+ * device_lock(&dev->dev), which would AB-BA deadlock against
+ * pcie_portdrv_remove() -> synchronize_irq() when @dev is a Port running from
+ * its own AER/DPC threaded IRQ handler.  pci_destroy_dev() sets
+ * PCI_DEV_REMOVED before device_del() (pm_runtime_remove() barrier) and takes
+ * pci_bus_sem for writing before pci_remove_bus() tears down bus/ECAM mappings
+ * or sriov_disable() clears VF Enable, so observing !PCI_DEV_REMOVED under
+ * pci_bus_sem guarantees @dev and its bus remain mapped.  Runtime PM get/put
+ * runs outside pci_bus_sem to avoid inverting against resume callbacks.
+ */
+static void pci_ers_clear_aer_status(struct pci_dev *dev, bool fatal,
+				     bool get_pm)
+{
+	bool pm_held = get_pm &&
+		       !test_bit(PCI_DEV_REMOVED, &dev->priv_flags) &&
+		       !pci_dev_is_disconnected(dev);
+
+	if (pm_held)
+		pm_runtime_get_sync(&dev->dev);
+
+	down_read(&pci_bus_sem);
+	if (!test_bit(PCI_DEV_REMOVED, &dev->priv_flags) &&
+	    !pci_dev_is_disconnected(dev)) {
+		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
+					   PCI_EXP_DEVSTA_UNC_MASK);
+		pci_aer_clear_nonfatal_status(dev);
+		if (fatal)
+			pci_aer_clear_fatal_status(dev);
+	}
+	up_read(&pci_bus_sem);
+
+	if (pm_held)
+		pm_runtime_put(&dev->dev);
+}
+
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pci_channel_state_t state,
 		pci_ers_result_t (*reset_subordinates)(struct pci_dev *pdev))
 {
 	int type = pci_pcie_type(dev);
 	struct pci_dev *bridge;
-	pci_ers_result_t status = PCI_ERS_RESULT_CAN_RECOVER;
+	struct pci_ers_report rep = { .result = PCI_ERS_RESULT_CAN_RECOVER };
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	struct pci_ers_devs devs;
+	int err;
 
 	/*
 	 * If the error was detected by a Root Port, Downstream Port, RCEC,
@@ -237,39 +550,68 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	else
 		bridge = pci_upstream_bridge(dev);
 
-	pci_walk_bridge(bridge, pci_pm_runtime_get_sync, NULL);
+	/*
+	 * Collect the affected devices once, under pci_bus_sem, and run all
+	 * recovery steps on them without holding it: the callbacks acquire
+	 * device_lock(), and holding pci_bus_sem around that inverts the
+	 * device_lock() -> pci_bus_sem order of paths which add or remove
+	 * VFs, e.g. sriov_numvfs_store().
+	 */
+	err = pci_ers_get_devs(bridge, &devs);
+	if (err) {
+		rep.result = PCI_ERS_RESULT_DISCONNECT;
+		goto failed;
+	}
+
+	pci_ers_pm_get(&devs);
 
 	pci_dbg(bridge, "broadcast error_detected message\n");
+	rep.any_present = false;
 	if (state == pci_channel_io_frozen)
-		pci_walk_bridge(bridge, report_frozen_detected, &status);
+		pci_ers_walk(&devs, report_frozen_detected, &rep);
 	else
-		pci_walk_bridge(bridge, report_normal_detected, &status);
+		pci_ers_walk(&devs, report_normal_detected, &rep);
+	if (devs.nr && !rep.any_present)
+		rep.result = PCI_ERS_RESULT_DISCONNECT;
 
-	if (status == PCI_ERS_RESULT_CAN_RECOVER) {
-		status = PCI_ERS_RESULT_RECOVERED;
+	if (rep.result == PCI_ERS_RESULT_CAN_RECOVER) {
+		rep.result = PCI_ERS_RESULT_RECOVERED;
+		rep.any_present = false;
 		pci_dbg(bridge, "broadcast mmio_enabled message\n");
-		pci_walk_bridge(bridge, report_mmio_enabled, &status);
+		pci_ers_walk(&devs, report_mmio_enabled, &rep);
+		if (devs.nr && !rep.any_present)
+			rep.result = PCI_ERS_RESULT_DISCONNECT;
 	}
 
-	if (status == PCI_ERS_RESULT_NEED_RESET ||
+	if (rep.result == PCI_ERS_RESULT_NEED_RESET ||
 	    state == pci_channel_io_frozen) {
+		down_read(&pci_bus_sem);
+		if (IS_ERR(pci_ers_subordinate_locked(bridge))) {
+			up_read(&pci_bus_sem);
+			rep.result = PCI_ERS_RESULT_DISCONNECT;
+			goto failed;
+		}
+		up_read(&pci_bus_sem);
 		if (reset_subordinates(bridge) != PCI_ERS_RESULT_RECOVERED) {
 			pci_warn(bridge, "subordinate device reset failed\n");
 			goto failed;
 		}
 	}
 
-	if (status == PCI_ERS_RESULT_NEED_RESET) {
-		status = PCI_ERS_RESULT_RECOVERED;
+	if (rep.result == PCI_ERS_RESULT_NEED_RESET) {
+		rep.result = PCI_ERS_RESULT_RECOVERED;
+		rep.any_present = false;
 		pci_dbg(bridge, "broadcast slot_reset message\n");
-		pci_walk_bridge(bridge, report_slot_reset, &status);
+		pci_ers_walk(&devs, report_slot_reset, &rep);
+		if (devs.nr && !rep.any_present)
+			rep.result = PCI_ERS_RESULT_DISCONNECT;
 	}
 
-	if (status != PCI_ERS_RESULT_RECOVERED)
+	if (rep.result != PCI_ERS_RESULT_RECOVERED)
 		goto failed;
 
 	pci_dbg(bridge, "broadcast resume message\n");
-	pci_walk_bridge(bridge, report_resume, &status);
+	pci_ers_walk(&devs, report_resume, NULL);
 
 	/*
 	 * If we have native control of AER, clear error status in the device
@@ -277,31 +619,29 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	 * it is responsible for clearing this status.  In that case, the
 	 * signaling device may not even be visible to the OS.
 	 */
-	if (host->native_aer) {
-		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
-					   PCI_EXP_DEVSTA_UNC_MASK);
-		pci_aer_clear_nonfatal_status(dev);
-	}
+	if (host->native_aer)
+		pci_ers_clear_aer_status(dev, false, false);
 
-	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
+	pci_ers_pm_put(&devs);
+	pci_ers_put_devs(&devs);
 
 	pci_info(bridge, "device recovery successful\n");
-	return status;
+	return rep.result;
 
 failed:
-	if (host->native_aer) {
-		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
-					   PCI_EXP_DEVSTA_UNC_MASK);
-		pci_aer_clear_nonfatal_status(dev);
-		pci_aer_clear_fatal_status(dev);
+	if (host->native_aer)
+		pci_ers_clear_aer_status(dev, true, err != 0);
+
+	if (err == -ENOMEM) {
+		pci_ers_fail_oom(bridge, state);
+	} else if (!err) {
+		pci_ers_pm_put(&devs);
+		pci_ers_walk(&devs, report_perm_failure_detected, NULL);
+		pci_ers_put_devs(&devs);
 	}
 
-	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
-
-	pci_walk_bridge(bridge, report_perm_failure_detected, NULL);
-
 	pci_info(bridge, "device recovery failed\n");
 
-	return status;
+	return rep.result;
 }
 EXPORT_SYMBOL_GPL(pcie_do_recovery);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 8b42857b6b14..6b0e1fad9892 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1263,7 +1263,7 @@ static struct pci_bus *pci_alloc_child_bus(struct pci_bus *parent,
 		child->resource[i] = &bridge->resource[PCI_BRIDGE_RESOURCES+i];
 		child->resource[i]->name = child->name;
 	}
-	bridge->subordinate = child;
+	WRITE_ONCE(bridge->subordinate, child);
 
 add_dev:
 	pci_set_bus_msi_domain(child);
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4e38..ae363f1791fa 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -105,7 +105,7 @@ static void pci_remove_bus_device(struct pci_dev *dev)
 			pci_remove_bus_device(child);
 
 		pci_remove_bus(bus);
-		dev->subordinate = NULL;
+		WRITE_ONCE(dev->subordinate, NULL);
 	}
 
 	pci_destroy_dev(dev);
diff --git a/include/linux/pci.h b/include/linux/pci.h
index eb0e227ba1bb..3aaf7e602607 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1980,7 +1980,6 @@ static inline int pcie_set_target_speed(struct pci_dev *port,
 
 #ifdef CONFIG_PCIEASPM
 int pci_disable_link_state(struct pci_dev *pdev, int state);
-int pci_disable_link_state_locked(struct pci_dev *pdev, int state);
 int pci_enable_link_state(struct pci_dev *pdev, int state);
 int pci_enable_link_state_locked(struct pci_dev *pdev, int state);
 void pcie_no_aspm(void);
@@ -1989,8 +1988,6 @@ bool pcie_aspm_enabled(struct pci_dev *pdev);
 #else
 static inline int pci_disable_link_state(struct pci_dev *pdev, int state)
 { return 0; }
-static inline int pci_disable_link_state_locked(struct pci_dev *pdev, int state)
-{ return 0; }
 static inline int pci_enable_link_state(struct pci_dev *pdev, int state)
 { return 0; }
 static inline int pci_enable_link_state_locked(struct pci_dev *pdev, int state)
