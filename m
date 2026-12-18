Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F2C606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=P3PsOBon;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iBnNZ9Qs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 002D060609;
	Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cy70WY2iBBLv; Fri, 18 Dec 2026 16:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2BCF3606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610710;
	b=D4jKUG90kmfHNFrodpxKFQz2r3QDbenMkfOQB7RqONdVkVyRcaVsxKJDRX9OJUNpu+HI
	 f/gKSWPddQZGpYccJguBP1pGpV1SHbjCRGdcwpdZurJaDv9nRkIFExPnMuTz2YtL+cUPs
	 F5rSRrjPyJqAMmRjUL6A2FPlSkE/JXVr02aS8GslzGASV5za58imGGUcE9iT8drG7ZJY2
	 uJ7ni9EuhiModEZHjD6Ao9myhb0457KijwQIBRK2VDiazDTOW2uqBIsXl39BE3LEx7KfH
	 /8uOpcqTYO7KyFPvuhX8eId49oguS+6NZnIskaX/IIIT0Amjb1QF6usQ2jyLu8q2PDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
	b=mf5O2Vnzce+vcw2rP4FvbwXtDtEB48rGOgZ0IVqdU1vAdB8hBI0JdkzubHJ9fgPtfiKc
	 3WALBbIjNbc+EwaGt8Ul7yd22c3BzB6VXY33R0mJA2Vyawko7O3BnPMBBVZu1GZfcfmkf
	 0cb6m2ztLIMzKH8w/TcyjtvivVq4N5iqyn3zUjs+Fwlk+B20y7HNKt/kKkXhFWs2bGNU0
	 f17gUYs1KBcpAMaS98hlBqOvtTdYTjt1GHu0SiI/5lnnI40J/HhsjPdyaMP/yzHj/iSI+
	 4L94qxHGbJhO38NPgmOLyvCOeMhr1cK5Qxijij5cRx6JTK2IZgxnQNdEfzURRauXQpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iBnNZ9Qs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610710;
	bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=P3PsOBonf6fsQ1oS3SbjPVGsQyaCRgD4S/kTq45AnRYiZTwifDg8C8cbRy/lYXdz6
	 SQJZufSJCtRSTm15IEMgaeuGwdbrtr8D226tF16+HE4+pez0B+PrdifBb3iinZhFqp
	 ATyJpTHkOYL+Sk7BDL7K4vceOCP+QDjHPDTjJaIL/B17QDQBAcF41dEWoDKWOVq4Te
	 UHIVmBFPatxIBSRqvUhFg+5/wIueljwI82mCkueVYCeTKFS1bHMZv+TRDJeUWVCMCR
	 EiR0cGtX9O/o45vlGVanQzTC0pPgGWENhJK2HPFcrChw/7htNSaapCklXN7VMRSEoY
	 m6WtCGvI26iRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BCF3606F1;
	Fri, 18 Dec 2026 16:18:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7E26D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A971D60626
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFV9cfupcwC8 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 03:36:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AB18860FA4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::648"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::648; helo=mail-pl1-x648.google.com;
 envelope-from=3paokaw0kaiqzi1pwlxzq6ivsowwotm.kwu@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=iBnNZ9Qs
Received: from mail-pl1-x648.google.com (mail-pl1-x648.google.com
 [IPv6:2607:f8b0:4864:20::648])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AB18860FA4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:30 +0000 (UTC)
Received: by mail-pl1-x648.google.com with SMTP id
 d9443c01a7336-2f04053e460so14124305ad.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797564990; x=1798169790; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
 b=iBnNZ9QsGhenTEdjAhrJdlesUIiAOkHRupLxOANt3N5pUGpSsk2NmJ74H/npFElfIE
 9iupDiYMbhqC6kBbtLYbDL1/mz9736K1dHILCv9ZtJ3dPzJzXjIR7TqG69sHRUKMDFO7
 8YhUNDx/NzfOn4c/drSVZ2ghFLG/9iYD9ZfY0ArJkWKK7tDlBAt02jxf/rbJZmSg6GRK
 8B7oL9jguwYCfdZOHLTwz9yT7YciVE0uirUB7drfe+xxilswtTRBL72SwS0kL2bKm40M
 19sS3FQs26VMaV2t8pRCdnD3GBpZ01K2dlt6xsmM339doE8B8h7QY1jl2OCXjrBpI7b8
 dj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797564990; x=1798169790;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
 b=ulTZbTRou7JP1Lo411aPR1E1ON/8fHcfh1Bjl0dEk+zXHakjRZsnl/5+TIlzWlMEzZ
 favdqhyoWqSLVn+Ut35Wh2lXmpWP7epIEx/WBhidpboR6SpTQcqGJNSUEFcfFPLzJfZi
 U9Eg7C/6VVImLpygx9EtCPsU1pSyQAcaSnFpgl8a32Rn+5doyAXMi2Tn+Z5hFEjRklNm
 7laZZoFB8DLQm3qBuYnw11ph8VJMR1da/ycfkXrn7hpk4LCccv2G5751uwnDafyD+1J1
 ttj1pR8t/kCF9I3m61D5d3YTdhR22e631HQOrAYVZ/MFk1jnRUZM2ckNZTZQWAs36JF0
 WSRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHskcpHcAJB1fpdb+FWcXWNbPPrs7TwZhLzy7UQocnupkZEXpA71TYcUnLXiZxkJnDYJqd1mTIBG3r4CUthXq4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHCb4BwHtRkfikb4Dk45rwmJyIdiOghZF2y9dyLWklDsBtNkx/N
 rxqZXUBASE4DoAKlGschMyhH8bP2ikUo1WfuLJEUSZqAj0Glj014z+QwGJ/Qrm/wn/cG3tVOviO
 OzvWivgvqCgOn1H8HVCJ8WGaJtcjqpz16vQ==
X-Received: from plbms5.prod.google.com ([2002:a17:903:ac5:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ea12:b0:2f4:9ef2:b431 with SMTP id
 d9443c01a7336-2f548b6a7e7mr37808865ad.9.1797564989563; 
 Thu, 17 Dec 2026 19:36:29 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:25 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-1-rathodpriyank@google.com>
Subject: [PATCH 0/4] PCI/ERR: Release pci_bus_sem across recovery callbacks
 and disconnect on failed reset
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 4-patch series fixes two PCIe error recovery problems hit on
multi-function SR-IOV devices and switches:

1. pcie_do_recovery() holds pci_bus_sem across driver pci_error_handlers
   callbacks, causing a circular locking deadlock if a PF driver calls
   pci_disable_sriov() from .error_detected() (pci_bus_sem ->
   pci_rescan_remove_lock -> pci_bus_sem).  Patch 1 snapshots the
   affected devices before releasing pci_bus_sem, validates
   dev->subordinate in all recursive bus walkers, converts the remaining
   slot_reset() callers off pci_disable_link_state_locked(), and drops
   that now-unused export.
2. When a subordinate bus reset fails, pci_bus_error_reset() collapses
   link-wait timeouts into -ENOTTY, aer_root_reset() maps all non-zero
   returns to PCI_ERS_RESULT_DISCONNECT, and pcie_do_recovery() leaves
   failed devices in pci_channel_io_frozen or pci_channel_io_normal so
   driver teardown and sysfs remove keep issuing MMIO/config accesses to
   dead hardware.  Patches 2-4 distinguish reset timeouts (-ETIMEDOUT)
   from unsupported resets (-ENOTTY -> PCI_ERS_RESULT_NONE), and mark
   snapshot devices and their SR-IOV VFs (including VFs on bridgeless
   virtual buses) disconnected before error-status clearing and
   perm_failure notifications.

Note on prerequisite:
This series builds on top of the standalone patch "PCI: Disconnect SR-IOV
VFs on virtual buses" (https://lore.kernel.org/linux-pci/20261217174338.1012986-1-rathodpriyank@google.com/).

Testing:
I verified these exact commits on QEMU q35 (x86_64, CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_LIST=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_PCI_IOV=y,
CONFIG_PCI_PF_STUB=y, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
CONFIG_PCIE_DPC=y, CONFIG_PCI_DOE=y, CONFIG_HOTPLUG_PCI_PCIE=y) with an
igb SR-IOV PF + two igbvf VFs on a bridgeless virtual bus (bus->self ==
NULL) and an e1000e NIC on a second Root Port:
- Patch 1 (drop pci_bus_sem across recovery callbacks): a PF driver
  calling pci_disable_sriov() from .error_detected() on fatal AER hits a
  lockdep circular-locking warning and deadlocks in pci_destroy_dev() ->
  down_write(&pci_bus_sem) without this patch, and completes recovery
  cleanly with 0 lockdep warnings after; fatal AER recovery on e1000e
  (e1000_io_slot_reset() -> e1000e_disable_aspm()) recovers cleanly with
  0 lockdep or atomic-sleep warnings.
- Patches 2-4 (-ETIMEDOUT, aer_root_reset() distinction, failed-reset
  disconnect):
  - With PCI_DEV_FLAGS_NO_BUS_RESET on the Root Port,
    pci_bus_error_reset() returns -ENOTTY and aer_root_reset() now
    returns PCI_ERS_RESULT_NONE (was DISCONNECT), leaving devices
    unmarked.
  - On simulated post-SBR link failure, pci_bus_error_reset() returns
    -ETIMEDOUT (was -ENOTTY), aer_root_reset() returns
    PCI_ERS_RESULT_DISCONNECT, the PF and both virtual-bus VFs are marked
    disconnected and receive perm_failure callbacks and DISCONNECT
    uevents while the Root Port stays normal, and subsequent sysfs remove
    issues 0 config reads/writes (was 4 PF + 6 VF reads, 3 PF + 6 VF
    writes).
  - Successful fatal recovery, non-fatal NO_AER_DRIVER failure, and fatal
    NO_AER_DRIVER failure after a successful reset all leave live devices
    unmarked.

Priyank Rathod (4):
  PCI/ERR: Don't hold pci_bus_sem across recovery callbacks
  PCI: Return -ETIMEDOUT from pci_bus_error_reset() on failed reset
  PCI/AER: Tell unsupported from failed resets in aer_root_reset()
  PCI/ERR: Mark devices disconnected if reset fails

 drivers/net/ethernet/intel/e1000e/netdev.c |   40 +-
 drivers/net/ethernet/intel/igc/igc_main.c  |    2 +-
 drivers/pci/bus.c                          |   77 +-
 drivers/pci/pci.c                          |   31 +-
 drivers/pci/pci.h                          |    3 +
 drivers/pci/pcie/aer.c                     |   34 +-
 drivers/pci/pcie/aspm.c                    |   39 +-
 drivers/pci/pcie/err.c                     | 1006 ++++++++++++++++++--
 drivers/pci/probe.c                        |    2 +-
 drivers/pci/remove.c                       |    2 +-
 include/linux/pci.h                        |    3 -
 11 files changed, 1090 insertions(+), 149 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
prerequisite-patch-id: a38b0ec1ce413b00e14bb284fdda0c4a090d2d01
