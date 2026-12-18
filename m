Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E13606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=i0mp0xXX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N/ynufaU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 559DD40BEC;
	Fri, 18 Dec 2026 16:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wkpByFobjnYX; Fri, 18 Dec 2026 16:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AB5E40E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610713;
	b=l5K8tvfmNfQz0gm1wzVJege2UU8b7S7m8tiViTqByH3qp26y/tx23LByA/9XOqdM37q6
	 t/kl/rTDHuTZN+2n22n6/hckseFQ4CUZOlBqTMzi6c9850VwE6xer0vio59AG9cSQ56h4
	 kvqyF0rLZi3lo59XQi+ez4Oi/+lvEO/iWu9SOMePZHqA2Khc+PlX1v+Q0tdx3T0PTZ1Gp
	 /aA5NJtrzlYuuKnwhTP3RPm0Ws+vb7NXVR5HTLfjLioMj06CtG4iUQ1kt3GgD2lylJjGn
	 +qhOLtPOCq57FDbuAFsvjax9tljL35E1KYdXgjFRJSmghKQ7SeBk1w/QqgqSbDKca8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
	b=bce1oKry4ogaTnJlp6A0M/143QYfh2dUEisNTGqefzNBmw1aE1QiSYc2I8qfT5OKjjUB
	 fOv9bV+OhvEYLpanJTR6qjU9bicx/6mp434xWHLvrDIaVyfwRbsoiNmmTaDaNps1wr1LY
	 NfSUeMwdI42Gms6GrdeYUBV+elRy8pPCQQSBlcePbCnsztSATvO0I79eRFpKXZFYoEVLw
	 TcBrZsC02EgoyiFOCUzMRpC/8zH6t18iZ9JZp5DBNq0UqIYVJyaG4ZQBXtHA0E7tWYEyL
	 xGH4tDcT+FNe66ICPyrwHwoifymI7AC3uomspBxVPIEnYya66S9nUaKMGt3aNIPQXmQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610713;
	bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i0mp0xXXWup2NuvGQecLUIs9hzfT0jv0chmKrHYSCNE/dTFMSrn7Z5LUwAz7bSceb
	 ezQ3u9Hmk89OrOMZZB3lYj9f3pYgzR5EXpc/jPMIVuVzIrBFefbl/GNvyrx/j39bi0
	 q7aJDQZ+sGwnOMS5UBCJKuZSkkqqzeepbq6D4em3VusBg3nyTtM5cDXdLRZ7JK1AmJ
	 7YA7gG6gZt+7Zds7bM8aV82/xjwReMmXfOzCrBqDstsCY2CiZrFVWTjcB+elAg6b6X
	 bvOf/XVXOHzKi3mDq4xnOJ+rzW2aR2jxSz5Bi6XVX/FbdMbqNNOKlFiXv5iSWgwzw7
	 OpB/e+klikXTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AB5E40E53;
	Fri, 18 Dec 2026 16:18:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE059D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF94A81E99
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YAuyqdy6F1ig for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 03:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 735A3812DC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=3rkokaw0kais6p8w3s46xdp2zv33v0t.r31@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=N/ynufaU
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 735A3812DC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:37 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b3fd219d07so1435990a91.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797564997; x=1798169797; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
 b=N/ynufaUgdOfckuk8n5Wbayw4BNkUuqLFe4KJEdrU/WuobtKtFGLBU1ZcYJTL92+dc
 WJDKyERtcnxH//UYg84c6brJ2ZDZ2N0kZMMWtgGXNeUFhjBW5PH6BixT6LTSE/Bf8w4y
 cSr9asKG0QjXloKYGZH+hsnMR36VjCI+JYjC2x6MHjkcZzhjGpFr3p2HrqCtv6cBYnvk
 /TAdMCz54uW+LDaFW94Xq1nJsDV6Ha7CrNKWQrao2Bts+sB6Y9jPDXd17g6kofM4tfNT
 jIsb7xh7VzPQhbmNkXodRkm67g3x2gN/JWPJp5NapeQxmxWNM8rJKou+XUg2WzDDnyob
 MqbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797564997; x=1798169797;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9W08O19wh7mSQJJD2zMy9HCtiGRfQJuMAQV87aO9kkQ=;
 b=dUA718WbwWmxPdjuP7Lmo9HxHdsEqImPgicE/TmwfwzUsbiMF7GfPD0GhOQeQQPyUh
 3rCErCL4SXMtDzzUaxBBQjNetpTOawYnTMe+FsyhLPzVItv49jhHWSOnwuATNmvpKuXs
 khAmWgqpzjGhHrxYGk5wKVinIKF5TgWhZkeRma22CD7TQUTdzypObbeb5qD0K61krFeI
 /YYG/GjjKKILohodUMbobgSJddNVLCww2UDB2LkLgr9QhHODmKIvtzoqX5LByZqTKiWs
 F0vPgMts8LLr0k2TE/Pu/Ghy9KN0ojJGPNNmAQ4ozVSiegB96Jcszd7fTkJ5UscaWgtf
 9CaA==
X-Forwarded-Encrypted: i=1;
 AL+hErEa5rS88bVhwBD5Xe21j79qjPey71dNKqiqrInVuMbkE5n4JL5Jxp2thJKHqSJ/qfk8tn+4FX6FMnnKn/naaYk=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEuCn+tA9zoywIqntUyr/ohe735De+n+T3RxClxSkJJ7oDM+EKV
 E+y8glf7zz98NN7DY3W0z+El6pFNzNClHKwM7pzt7v2CxoH/vnhSvAnVJsxvLHmSYTqoCTpJx3o
 CoRS/SfHXjXp30kp+t8whLFqdyhuKJMuWCQ==
X-Received: from pjk16.prod.google.com ([2002:a17:90b:5590:b0:3b4:861e:fb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8a:b0:3b9:7cd0:2eac with SMTP id
 98e67ed59e1d1-3b97cd035fbmr2136925a91.9.1797564996344; 
 Thu, 17 Dec 2026 19:36:36 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:29 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-5-rathodpriyank@google.com>
Subject: [PATCH 4/4] PCI/ERR: Mark devices disconnected if reset fails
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When pcie_do_recovery() fails because reset_subordinates() attempted a
reset and it failed (returning PCI_ERS_RESULT_DISCONNECT), the devices'
drivers get error_detected(pci_channel_io_perm_failure), but the devices
stay in pci_channel_io_frozen or pci_channel_io_normal.
pci_dev_is_disconnected() remains false, so the drivers' teardown and a
subsequent unbind continue accessing devices that did not come back from
reset, or whose BARs and Command register are at reset defaults.  MMIO
accesses then target unassigned addresses and can raise further,
possibly fatal, errors.

When reset_subordinates() returns PCI_ERS_RESULT_DISCONNECT, mark the
affected devices disconnected before clearing error status on @dev,
dropping their runtime PM references, and notifying their drivers:

- Run pci_ers_disconnect() before the host->native_aer status-clearing
  block, so a dead subordinate endpoint or RCiEP @dev is already marked
  disconnected and config reads/writes to it are skipped (avoiding
  spurious errors after aer_root_reset() re-enabled AER IRQs), while a
  live Port or RCEC @dev is untouched and still has its status cleared.
- Iterate only over the pre-reset snapshot @devs under pci_bus_sem
  without acquiring device_lock(), skipping devices with PCI_DEV_REMOVED
  set.  Walking @devs rather than the live bridge->subordinate bus
  avoids racing with pciehp re-enumeration and disconnecting a newly
  hot-added healthy replacement device, while still stopping a
  concurrent driver ->remove() right away and keeping DOE mailboxes safe
  from pci_destroy_dev() teardown.
- Add pci_walk_bus_direct_vfs_locked() to walk VFs on a bus and its
  direct bridgeless virtual child buses without recursing into bridged
  subordinates.  Sort PFs by immutable (bus, dev) pointer addresses
  outside pci_bus_sem and deduplicate each distinct pf->bus so multi-PF
  and ARI SR-IOV buses are scanned once per pass in O((D + V) log P)
  rather than quadratically per PF, covering both SR-IOV VFs on
  bridgeless virtual buses below a Port and VFs of an RCiEP PF whose FLR
  failed (PCIe r7.0 sec 7.5.3.4: performing FLR on a PF clears VF Enable
  so its VFs no longer exist).  In pci_ers_disconnect(), preserve @devs
  DFS walk order by sorting PFs in a separate inline-32 / unlocked
  memalloc_noio-scoped kvmalloc_array() array (falling back to sorted
  32-PF batches on -ENOMEM).
- After notifying @devs (which acquires and releases device_lock() on
  every PF in @devs, draining any in-flight sriov_enable() on those PFs)
  and before releasing its references via pci_ers_put_devs(), notify any
  remaining non-removed SR-IOV VFs of disconnected PFs in @devs that
  were not in @devs (virtual-bus VFs, RCiEP VFs, and late VFs added by a
  drained sriov_enable(), marking late VFs disconnected under
  pci_bus_sem) via pci_ers_notify_extra_vfs():
  - Fast-path return when @devs contains no PFs; otherwise sort
    @devs->devs in place by (bus, dev) outside pci_bus_sem for per-bus
    deduplication and O(log N) binary search membership checks (only
    order-independent pci_ers_put_devs() remains).
  - Collect extra VFs into a single-pass snapshot (inline 32-entry
    buffer with unlocked memalloc_noio-scoped kvmalloc_array() and
    overflow retry for larger hierarchies) with a zero-allocation
    sorted-BDF batch fallback (checking O(1) BDF window bounds before
    O(log N) lookup) on -ENOMEM.
- Don't mark a Root Port or Downstream Port itself, which is not reset,
  or an RCEC, whose AER service would then misinterpret all-ones Root
  Error Status reads.
- Do not mark devices disconnected when no reset was attempted
  (PCI_ERS_RESULT_NONE) or when reset_subordinates() succeeded
  (PCI_ERS_RESULT_RECOVERED): after a successful reset,
  report_slot_reset() may have run and drivers may have restored config
  space and re-enabled Bus Master DMA and MSI-X.  Marking live devices
  disconnected would drop config writes in pci_clear_master() and
  do_pci_disable_device() and cause pci_msix_shutdown() to return early,
  leaving DMA and MSI-X enabled across teardown and unbind.

This is a user-visible change for devices whose reset failed: once
marked disconnected, their config space reads return ~0, writes are
dropped, and a driver bound later cannot use them.  Only removing the
device (sysfs "remove", hot-unplug) and rescanning brings it back.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/bus.c      |  33 +++
 drivers/pci/pci.h      |   3 +
 drivers/pci/pcie/err.c | 538 ++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 573 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index cba6e8d32515..55d70f411646 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -627,6 +627,39 @@ void pci_walk_bus_locked(struct pci_bus *top, int (*cb)(struct pci_dev *, void *
 	__pci_walk_bus(top, cb, userdata);
 }
 
+int pci_walk_bus_direct_vfs_locked(struct pci_bus *bus,
+				   int (*cb)(struct pci_dev *, void *),
+				   void *userdata)
+{
+	struct pci_bus *child;
+	struct pci_dev *dev;
+	int ret;
+
+	lockdep_assert_held(&pci_bus_sem);
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!dev->is_virtfn)
+			continue;
+		ret = cb(dev, userdata);
+		if (ret)
+			return ret;
+	}
+
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
+			continue;
+		list_for_each_entry(dev, &child->devices, bus_list) {
+			if (!dev->is_virtfn)
+				continue;
+			ret = cb(dev, userdata);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
 struct pci_bus *pci_bus_get(struct pci_bus *bus)
 {
 	if (bus)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index c7090e358afe..f2e80bab03d5 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -573,6 +573,9 @@ void pci_walk_bus_vfs(struct pci_bus *top, int (*cb)(struct pci_dev *, void *),
 		      void *userdata);
 void pci_walk_pf_vfs(struct pci_dev *pf, int (*cb)(struct pci_dev *, void *),
 		     void *userdata);
+int pci_walk_bus_direct_vfs_locked(struct pci_bus *bus,
+				   int (*cb)(struct pci_dev *, void *),
+				   void *userdata);
 
 const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index 81268b445b58..e2aecc145a66 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -20,6 +20,7 @@
 #include <linux/aer.h>
 #include <linux/sched/mm.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/string.h>
 #include "portdrv.h"
 #include "../pci.h"
@@ -522,6 +523,526 @@ static void pci_ers_clear_aer_status(struct pci_dev *dev, bool fatal,
 		pm_runtime_put(&dev->dev);
 }
 
+/*
+ * Mark @dev disconnected unless it is already disconnected or being destroyed.
+ * pci_destroy_dev() sets PCI_DEV_REMOVED, then unlinks the device under
+ * pci_bus_sem before freeing its DOE mailboxes.  Must be called with
+ * pci_bus_sem held.
+ */
+static int pci_ers_set_disconnected(struct pci_dev *dev, void *unused)
+{
+	if (!test_bit(PCI_DEV_REMOVED, &dev->priv_flags) &&
+	    !pci_dev_is_disconnected(dev))
+		pci_dev_set_disconnected(dev, NULL);
+
+	return 0;
+}
+
+/*
+ * Total order by immutable (bus, dev) pointer addresses.  Does not dereference
+ * ->bus, so it is safe outside pci_bus_sem as long as both devices remain
+ * pinned.
+ */
+static int pci_ers_cmp_dev(const void *a, const void *b)
+{
+	const struct pci_dev *da = *(const struct pci_dev * const *)a;
+	const struct pci_dev *db = *(const struct pci_dev * const *)b;
+	unsigned long ba = (unsigned long)da->bus;
+	unsigned long bb = (unsigned long)db->bus;
+
+	if (ba < bb)
+		return -1;
+	if (ba > bb)
+		return 1;
+	if ((unsigned long)da < (unsigned long)db)
+		return -1;
+	if ((unsigned long)da > (unsigned long)db)
+		return 1;
+	return 0;
+}
+
+static bool pci_ers_dev_after(const struct pci_dev *a, const struct pci_dev *b)
+{
+	unsigned long ba = (unsigned long)a->bus;
+	unsigned long bb = (unsigned long)b->bus;
+
+	if (ba != bb)
+		return ba > bb;
+	return (unsigned long)a > (unsigned long)b;
+}
+
+/* @ed->devs must be sorted by (bus, dev) via pci_ers_cmp_dev(). */
+static bool pci_ers_devs_contains(const struct pci_ers_devs *ed,
+				  const struct pci_dev *dev)
+{
+	unsigned long target_bus = (unsigned long)dev->bus;
+	unsigned long target_dev = (unsigned long)dev;
+	unsigned int lo = 0, hi = ed->nr;
+
+	while (lo < hi) {
+		unsigned int mid = lo + (hi - lo) / 2;
+		const struct pci_dev *cur = ed->devs[mid];
+		unsigned long cur_bus = (unsigned long)cur->bus;
+		unsigned long cur_dev = (unsigned long)cur;
+
+		if (cur_bus == target_bus && cur_dev == target_dev)
+			return true;
+		if (cur_bus < target_bus ||
+		    (cur_bus == target_bus && cur_dev < target_dev))
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	return false;
+}
+
+struct pci_ers_vf_walk {
+	const struct pci_ers_devs *pfs;
+	const struct pci_ers_batch *batch;
+	int (*cb)(struct pci_dev *dev, void *data);
+	void *userdata;
+};
+
+static int pci_ers_vf_walk_cb(struct pci_dev *vf, void *data)
+{
+	struct pci_ers_vf_walk *w = data;
+	struct pci_dev *pf;
+
+	if (w->batch) {
+		u16 bdf = pci_dev_id(vf);
+
+		/*
+		 * Check O(1) BDF window bounds before O(log N) @pfs lookup so
+		 * already-processed and out-of-window VFs perform zero binary
+		 * searches under pci_bus_sem.
+		 */
+		if (bdf < w->batch->min_bdf)
+			return 0;
+		if (w->batch->nr == ARRAY_SIZE(w->batch->devs) &&
+		    bdf >= w->batch->bdfs[w->batch->nr - 1])
+			return 0;
+	}
+
+	pf = pci_physfn(vf);
+	if (!pf->is_physfn ||
+	    test_bit(PCI_DEV_REMOVED, &pf->priv_flags) ||
+	    !pci_dev_is_disconnected(pf) ||
+	    !pci_ers_devs_contains(w->pfs, pf))
+		return 0;
+
+	return w->cb(vf, w->userdata);
+}
+
+/*
+ * Walk VFs belonging to disconnected non-removed PFs in @ed, scanning each
+ * distinct pf->bus and its direct bridgeless virtual child buses once.
+ * @ed->devs must be sorted by (bus, dev) via pci_ers_cmp_dev().  When @batch
+ * is non-NULL, out-of-window VFs are skipped in O(1) before probing @ed.
+ * Observing !PCI_DEV_REMOVED on a PF under pci_bus_sem guarantees pf->bus has
+ * not been torn down.
+ */
+static void pci_ers_walk_pf_vfs_locked(const struct pci_ers_devs *ed,
+				       const struct pci_ers_batch *batch,
+				       int (*cb)(struct pci_dev *, void *),
+				       void *userdata)
+{
+	struct pci_ers_vf_walk w = {
+		.pfs = ed,
+		.batch = batch,
+		.cb = cb,
+		.userdata = userdata,
+	};
+	struct pci_bus *last_bus = NULL;
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *pf = ed->devs[i];
+
+		if (!pf->is_physfn ||
+		    test_bit(PCI_DEV_REMOVED, &pf->priv_flags) ||
+		    !pci_dev_is_disconnected(pf))
+			continue;
+
+		if (pf->bus == last_bus)
+			continue;
+		last_bus = pf->bus;
+
+		if (pci_walk_bus_direct_vfs_locked(last_bus,
+						   pci_ers_vf_walk_cb, &w))
+			break;
+	}
+}
+
+static void pci_ers_disconnect_snapshot_locked(struct pci_dev *bridge,
+					       const struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+
+		pci_ers_set_disconnected(d, NULL);
+	}
+}
+
+static void pci_ers_pfs_batch_add(struct pci_dev *pf, struct pci_ers_devs *pfs,
+				  const struct pci_dev *after)
+{
+	unsigned int i;
+
+	if (after && !pci_ers_dev_after(pf, after))
+		return;
+	if (pfs->nr == pfs->max &&
+	    !pci_ers_dev_after(pfs->devs[pfs->nr - 1], pf))
+		return;
+
+	for (i = 0; i < pfs->nr; i++) {
+		if (pf == pfs->devs[i])
+			return;
+		if (pci_ers_dev_after(pfs->devs[i], pf))
+			break;
+	}
+
+	if (pfs->nr < pfs->max) {
+		if (i < pfs->nr)
+			memmove(&pfs->devs[i + 1], &pfs->devs[i],
+				(pfs->nr - i) * sizeof(*pfs->devs));
+		pfs->nr++;
+	} else if (i + 1 < pfs->nr) {
+		memmove(&pfs->devs[i + 1], &pfs->devs[i],
+			(pfs->nr - 1 - i) * sizeof(*pfs->devs));
+	}
+	pfs->devs[i] = pf;
+}
+
+static void pci_ers_disconnect_pfs_oom(struct pci_dev *bridge,
+				       const struct pci_ers_devs *ed,
+				       struct pci_ers_devs *pfs)
+{
+	const struct pci_dev *after = NULL;
+	unsigned int i;
+
+	pfs->devs = pfs->inline_devs;
+	pfs->max = ARRAY_SIZE(pfs->inline_devs);
+
+	for (;;) {
+		pfs->nr = 0;
+		for (i = 0; i < ed->nr; i++) {
+			struct pci_dev *d = ed->devs[i];
+
+			if (d == bridge &&
+			    pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+				continue;
+			if (d->is_physfn)
+				pci_ers_pfs_batch_add(d, pfs, after);
+		}
+
+		if (!pfs->nr)
+			break;
+
+		down_read(&pci_bus_sem);
+		pci_ers_walk_pf_vfs_locked(pfs, NULL,
+					   pci_ers_set_disconnected, NULL);
+		up_read(&pci_bus_sem);
+
+		after = pfs->devs[pfs->nr - 1];
+	}
+}
+
+/*
+ * Mark all non-removed devices in the pre-reset snapshot @ed and their SR-IOV
+ * VFs (including VFs on bridgeless virtual buses and VFs of an RCiEP PF)
+ * disconnected without acquiring device_lock(), so a concurrent driver
+ * ->remove() stops accessing dead hardware right away.  Walking @ed rather
+ * than the live bridge->subordinate bus avoids racing with pciehp
+ * re-enumeration and disconnecting a newly hot-added replacement device, while
+ * sorting PFs by (bus, dev) lets pci_ers_walk_pf_vfs_locked() scan each
+ * distinct pf->bus once without disturbing @ed's DFS walk order.  A Port is
+ * not reset itself, and marking an RCEC disconnected would make its AER
+ * service misinterpret all-ones Root Error Status reads.
+ */
+static noinline void pci_ers_disconnect(struct pci_dev *bridge,
+					const struct pci_ers_devs *ed)
+{
+	struct pci_ers_devs pfs;
+	unsigned int nr_pfs = 0;
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+		if (d->is_physfn)
+			nr_pfs++;
+	}
+
+	if (!nr_pfs) {
+		down_read(&pci_bus_sem);
+		pci_ers_disconnect_snapshot_locked(bridge, ed);
+		up_read(&pci_bus_sem);
+		return;
+	}
+
+	if (nr_pfs <= ARRAY_SIZE(pfs.inline_devs)) {
+		pfs.devs = pfs.inline_devs;
+	} else {
+		unsigned int noio = memalloc_noio_save();
+
+		pfs.devs = kvmalloc_array(nr_pfs, sizeof(*pfs.devs),
+					  GFP_KERNEL);
+		memalloc_noio_restore(noio);
+		if (!pfs.devs) {
+			down_read(&pci_bus_sem);
+			pci_ers_disconnect_snapshot_locked(bridge, ed);
+			up_read(&pci_bus_sem);
+			pci_ers_disconnect_pfs_oom(bridge, ed, &pfs);
+			return;
+		}
+	}
+
+	pfs.nr = 0;
+	pfs.max = nr_pfs;
+	for (i = 0; i < ed->nr; i++) {
+		struct pci_dev *d = ed->devs[i];
+
+		if (d == bridge && pci_pcie_type(d) != PCI_EXP_TYPE_RC_END)
+			continue;
+		if (d->is_physfn)
+			pfs.devs[pfs.nr++] = d;
+	}
+
+	if (pfs.nr > 1)
+		sort(pfs.devs, pfs.nr, sizeof(*pfs.devs), pci_ers_cmp_dev,
+		     NULL);
+
+	down_read(&pci_bus_sem);
+	pci_ers_disconnect_snapshot_locked(bridge, ed);
+	pci_ers_walk_pf_vfs_locked(&pfs, NULL, pci_ers_set_disconnected, NULL);
+	up_read(&pci_bus_sem);
+
+	if (pfs.devs != pfs.inline_devs)
+		kvfree(pfs.devs);
+}
+
+static bool pci_ers_has_physfn(const struct pci_ers_devs *ed)
+{
+	unsigned int i;
+
+	for (i = 0; i < ed->nr; i++)
+		if (ed->devs[i]->is_physfn)
+			return true;
+
+	return false;
+}
+
+struct pci_ers_extra_ctx {
+	const struct pci_ers_devs *notified;
+	struct pci_ers_devs *extra;
+	unsigned int count;
+	bool overflow;
+};
+
+static int pci_ers_count_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_ctx *ctx = data;
+
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(ctx->notified, dev))
+		return 0;
+
+	/*
+	 * A concurrent sriov_enable() on a disconnected PF in @notified that
+	 * was drained by report_perm_failure_detected(pf) may have added VFs
+	 * in pci_channel_io_normal after pci_ers_disconnect() ran; mark them
+	 * disconnected now under pci_bus_sem.
+	 */
+	pci_ers_set_disconnected(dev, NULL);
+
+	ctx->count++;
+	return 0;
+}
+
+static int pci_ers_add_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_ctx *ctx = data;
+
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(ctx->notified, dev))
+		return 0;
+
+	pci_ers_set_disconnected(dev, NULL);
+
+	/*
+	 * A concurrent pci_bus_sem reader can disconnect another PF via
+	 * lockless xchg() between the count and add walks; signal overflow so
+	 * the caller retries cleanly without hitting WARN_ON_ONCE.
+	 */
+	if (ctx->extra->nr == ctx->extra->max) {
+		ctx->overflow = true;
+		return 1;
+	}
+
+	ctx->extra->devs[ctx->extra->nr++] = pci_dev_get(dev);
+	return 0;
+}
+
+static int pci_ers_get_extra_vfs(const struct pci_ers_devs *notified,
+				 struct pci_ers_devs *extra)
+{
+	struct pci_dev **devs = extra->inline_devs;
+	unsigned int cap = ARRAY_SIZE(extra->inline_devs);
+	struct pci_ers_extra_ctx ctx = {
+		.notified = notified,
+		.extra = extra,
+	};
+
+	extra->devs = extra->inline_devs;
+	extra->nr = 0;
+	extra->max = 0;
+
+	for (;;) {
+		struct pci_dev **new_devs;
+		unsigned int new_cap;
+		unsigned int noio;
+
+		down_read(&pci_bus_sem);
+		ctx.count = 0;
+		pci_ers_walk_pf_vfs_locked(notified, NULL,
+					   pci_ers_count_extra_vf, &ctx);
+		if (ctx.count <= cap) {
+			ctx.overflow = false;
+			if (ctx.count) {
+				extra->devs = devs;
+				extra->max = cap;
+				pci_ers_walk_pf_vfs_locked(notified, NULL,
+							   pci_ers_add_extra_vf,
+							   &ctx);
+			}
+			up_read(&pci_bus_sem);
+			if (ctx.overflow) {
+				pci_ers_put_devs(extra);
+				extra->devs = extra->inline_devs;
+				extra->nr = 0;
+				extra->max = 0;
+				devs = extra->inline_devs;
+				cap = ARRAY_SIZE(extra->inline_devs);
+				continue;
+			}
+			if (!ctx.count && devs != extra->inline_devs)
+				kvfree(devs);
+			return 0;
+		}
+		up_read(&pci_bus_sem);
+
+		if (devs != extra->inline_devs)
+			kvfree(devs);
+
+		/* Grow geometrically to avoid O(N) retry churn during SR-IOV enable. */
+		new_cap = cap <= UINT_MAX / 2 ? max(ctx.count, cap * 2) :
+						ctx.count;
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
+struct pci_ers_extra_batch {
+	struct pci_ers_batch batch;
+	const struct pci_ers_devs *notified;
+};
+
+static int pci_ers_batch_add_extra_vf(struct pci_dev *dev, void *data)
+{
+	struct pci_ers_extra_batch *eb = data;
+
+	/*
+	 * O(1) BDF window bounds have already been checked in
+	 * pci_ers_vf_walk_cb() before any @notified lookup.
+	 */
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags) ||
+	    pci_ers_devs_contains(eb->notified, dev))
+		return 0;
+
+	pci_ers_set_disconnected(dev, NULL);
+
+	return pci_ers_batch_add(dev, &eb->batch);
+}
+
+static noinline void pci_ers_notify_extra_vfs_oom(const struct pci_ers_devs *ed)
+{
+	struct pci_ers_extra_batch eb;
+	unsigned int i;
+
+	eb.notified = ed;
+	eb.batch.min_bdf = 0;
+
+	for (;;) {
+		eb.batch.nr = 0;
+
+		down_read(&pci_bus_sem);
+		pci_ers_walk_pf_vfs_locked(ed, &eb.batch,
+					   pci_ers_batch_add_extra_vf, &eb);
+		for (i = 0; i < eb.batch.nr; i++)
+			pci_dev_get(eb.batch.devs[i]);
+		up_read(&pci_bus_sem);
+
+		if (!eb.batch.nr)
+			break;
+
+		for (i = 0; i < eb.batch.nr; i++) {
+			report_perm_failure_detected(eb.batch.devs[i], NULL);
+			pci_dev_put(eb.batch.devs[i]);
+		}
+
+		eb.batch.min_bdf = (u32)eb.batch.bdfs[eb.batch.nr - 1] + 1;
+		if (eb.batch.min_bdf > 0xffff)
+			break;
+	}
+}
+
+/*
+ * Notify any SR-IOV VFs of disconnected PFs in @ed that were not in the
+ * pre-reset snapshot @ed (VFs on bridgeless virtual child buses, VFs of an
+ * RCiEP PF, or late VFs added by an in-flight sriov_enable() that was drained
+ * when report_perm_failure_detected() acquired device_lock() on the PF),
+ * marking any late VFs disconnected first.  Sorts @ed->devs in place by
+ * (bus, dev) outside pci_bus_sem for per-bus deduplication and O(log N)
+ * lookup; must be called after pci_ers_walk(@ed) and before
+ * pci_ers_put_devs(@ed) so pointers in @ed remain pinned and cannot be reused.
+ */
+static noinline void pci_ers_notify_extra_vfs(struct pci_ers_devs *ed)
+{
+	struct pci_ers_devs extra;
+
+	if (!pci_ers_has_physfn(ed))
+		return;
+
+	if (ed->nr > 1)
+		sort(ed->devs, ed->nr, sizeof(*ed->devs), pci_ers_cmp_dev,
+		     NULL);
+
+	if (pci_ers_get_extra_vfs(ed, &extra)) {
+		pci_ers_notify_extra_vfs_oom(ed);
+		return;
+	}
+
+	pci_ers_walk(&extra, report_perm_failure_detected, NULL);
+	pci_ers_put_devs(&extra);
+}
+
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pci_channel_state_t state,
 		pci_ers_result_t (*reset_subordinates)(struct pci_dev *pdev))
@@ -530,6 +1051,7 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	struct pci_dev *bridge;
 	struct pci_ers_report rep = { .result = PCI_ERS_RESULT_CAN_RECOVER };
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	pci_ers_result_t reset_res = PCI_ERS_RESULT_NONE;
 	struct pci_ers_devs devs;
 	int err;
 
@@ -592,7 +1114,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 			goto failed;
 		}
 		up_read(&pci_bus_sem);
-		if (reset_subordinates(bridge) != PCI_ERS_RESULT_RECOVERED) {
+		reset_res = reset_subordinates(bridge);
+		if (reset_res != PCI_ERS_RESULT_RECOVERED) {
 			pci_warn(bridge, "subordinate device reset failed\n");
 			goto failed;
 		}
@@ -629,6 +1152,17 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	return rep.result;
 
 failed:
+	/*
+	 * If a reset was attempted and failed, the devices did not come back
+	 * and ->slot_reset() has not run.  Mark the snapshot devices and their
+	 * SR-IOV VFs disconnected before clearing error status on @dev,
+	 * dropping runtime PM references, and notifying their drivers of the
+	 * permanent failure, so neither error status clearing nor
+	 * teardown/unbind accesses dead hardware.
+	 */
+	if (reset_res == PCI_ERS_RESULT_DISCONNECT)
+		pci_ers_disconnect(bridge, &devs);
+
 	if (host->native_aer)
 		pci_ers_clear_aer_status(dev, true, err != 0);
 
@@ -637,6 +1171,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	} else if (!err) {
 		pci_ers_pm_put(&devs);
 		pci_ers_walk(&devs, report_perm_failure_detected, NULL);
+		if (reset_res == PCI_ERS_RESULT_DISCONNECT)
+			pci_ers_notify_extra_vfs(&devs);
 		pci_ers_put_devs(&devs);
 	}
 
