Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA1F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5AuY9+Ck;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HT8MUjA/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE58540BEC;
	Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HVGMR4yz_YpA; Fri, 18 Dec 2026 16:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E6D4340CB0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610711;
	b=J9MUqLF6lg+zURWoeNEesDd6NESt6mUua8qTc7kBb+4u2UnbzBB5OmCj1JnDwviCwxqi
	 C7vwxKTtD1KeBMDCMyM04PEGKC5cMelWJA+V6I0wZNpTEa2FjZWXGubsL6N5qQ5MGXlrX
	 JOfj4Hsq2C6nFEsbKFqFLQYhWJ8lk/k6jnNLMdLnH1zCcA3/OiuIVq0PCVneYl9hwH1pE
	 4W1Y04Lr9nhOZ0/ySNL/f74cJJhEJFdJhyODnabd79Dn9HX3NTx0eW/kkeQ2R+SV0nWzv
	 /bcGfviXRIObZaG3bJfXb8g4+Hlzd/7fyWayVPSHsjCKrsK0v8KUEEd1fmAHYb1KShw==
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
	bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
	b=rN1LFF6S76v928+HRJwPjkH4rfcaG9/hldICr1/DcleHGWxeWRJfwxeFxgIQsIaouQ0i
	 Nlw6LO4xRNxtNBjTEQWQntrSqvnKFdf0t1QXdaAbCip9YF+Yv59+F4nwszrHTI2LAEjXV
	 QorjuDG8VzVwoRdo9YIaV1f81vrCCDaP4vp/AoZBJCsn1NE+rCXvUe5nsdrELS5Ksck4m
	 QsX/UsFMJ12zZf1ahPAfIeVmH0AiktXCsgKKVVTKqWYascWI0mj2S9CH6cN99d2zj3XCB
	 RSFnhrOHw3WMWFgOEj1ZUquwSt7e7/+pyQ4JkZox30AX45CtxVE7pJ73f3oGqtmo7ww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610710;
	bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5AuY9+Cki1V0i6VVT9vTPxZGFO4bs5Mgoby5WHaTVLToBVg1rk5lWV/ueO/pFFlhZ
	 +FMM9/XfAuCbZ+V9aAI7/eeRIXXud/qP6KhdwM7KWbZqo4/sqfSOCwnNzg2Ml44xzs
	 pkc7Z1UE25m7GSBtuODiQcBBGSuPStZSm7sVUEzmCo2u+fuKxSspKfaC/ic5mGPyZC
	 jrDGIj7JhvJTRb2vRYn5KlqUPMS+q0fMYd6HsvzYSIFhD7heM2a02PiU8bZlNSUmCT
	 /30MOxw+lvs6Olc53Z85msmmuwqgMYysPfsNFRfjQ+EmYXyOj6Ow8Pea7MoB2ZJbyh
	 ifUJA26RYVi8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6D4340CB0;
	Fri, 18 Dec 2026 16:18:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ABEED3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60EDE60FA7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HWkYHUGttGfk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 03:36:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1A9160626
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::646"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::646; helo=mail-pl1-x646.google.com;
 envelope-from=3p6okaw0kaiy1k3rynz1s8kxuqyyqvo.myw@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=HT8MUjA/
Received: from mail-pl1-x646.google.com (mail-pl1-x646.google.com
 [IPv6:2607:f8b0:4864:20::646])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1A9160626
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:32 +0000 (UTC)
Received: by mail-pl1-x646.google.com with SMTP id
 d9443c01a7336-2f17334f36fso14025685ad.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797564992; x=1798169792; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
 b=HT8MUjA/uApUpmib60JjCzXbcAw9IrYVVQe3d9yPSkQl9j8bxqiHW54M6xQBkDSLdg
 nJfo5E81t+H2pO+x3ku6YrSXsOQKRz57fGiYpRSOLS/NWBrGpUOlBA8+LGiKiBMYhaOs
 sNQ+Iaf+5OeIn/OBTy6AOT92TkxnNgcpOvT7V0fRMfcWuHfNPdUtfrnGdwXk5rSMxp2y
 jLj28PAmneWwe6MF/Mu1+O6CSE96o08ts2L7EbcOuD0HWpbUbw+D4MIqWtEtivn5VAHP
 D107XbwStg0Q18C6hCdOYKqLwU/PSRmx6MBUXYFvdlRNAWYBLQRW/LoA+PMchoWd2tWm
 EODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797564992; x=1798169792;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
 b=FoSkuquYSe7rsIZI/mYEkrj/KBRlqN5Wvxf4asIPH3A5SpC5TkCbsvmuB00drQRslE
 uymirZ9PsIHqadsG7bw0R0/dAgisAg8A0Vjs53Yx2LFO9PRU7BZZnBG8jxd+qe36V7+o
 BVuF5u5rxXaRv2tXh/1UUi13AutzoSf6NDopprvsw6qIeX89IIDwc9K+7Gr0vnoYnGTZ
 sC5n001C36D6t5uTKJzTdUaEsDmzNjtLQbEn3ENPjeVGuIBnP+KXT9PZ7tIHB3YF2SFh
 xVwot8HKZNkL73+jgrGlkwxzhUKSHcTM8dkKpwmPoQjXt2KPZhOevJRHTrwlVOf46XfJ
 C09g==
X-Forwarded-Encrypted: i=1;
 AL+hErFHHAExgsXP29yAxJW8Ru3uyVbimAqrSE7dtEV38leWmwR3sCt0Pn+35XZ5+OdbncvpJOnIj3XZlRR1KgFaA0I=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFozS2pV0wHbvvK3v5N3lWaX2vmszw8/o1lGmAl3zQ6l06WMqBw
 Krd4Q2x7ofHolJhCW5LMcUawrJnzwTCElYDIxCARqq9Yvxf6nYnWei7nHDQRjwoShXibpfW9J7k
 ZOliy6nCaUxiPFWdCYrBVRSlU5J53swIa8g==
X-Received: from plhs18.prod.google.com ([2002:a17:903:3212:b0:2ef:f76f:c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d2cb:b0:2f0:7707:22a0 with SMTP id
 d9443c01a7336-2f56b5383e2mr8094885ad.16.1797564991546; 
 Thu, 17 Dec 2026 19:36:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:27 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-3-rathodpriyank@google.com>
Subject: [PATCH 2/4] PCI: Return -ETIMEDOUT from pci_bus_error_reset() on
 failed reset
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

pci_bus_error_reset() returns -ENOTTY both when no slot or bus reset is
available and when a reset was performed but the devices below the
bridge did not become accessible again, because
pci_bridge_wait_for_secondary_bus() and pci_dev_wait() report a timeout
as -ENOTTY.  Error recovery cannot tell "reset not attempted" from
"reset attempted and failed".

- Track whether pci_slot_reset() actually invoked the hotplug driver's
  ->reset_slot() callback and map a resulting -ENOTTY to -ETIMEDOUT.
- Map -ENOTTY from pci_bus_reset() after the Secondary Bus Reset was
  issued to -ETIMEDOUT.
- Document the return values of pci_bus_error_reset().

Probing and pci_dev_reset_slot_function() keep returning -ENOTTY, so
__pci_reset_function_locked() still falls through to the next reset
method.  All current callers of pci_bus_error_reset() treat any non-zero
return as failure, so there is no functional change for them.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..d789ecdf53b8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4988,21 +4988,30 @@ static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 	return pci_bridge_secondary_bus_reset(dev->bus->self);
 }
 
-static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+static int __pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe,
+				    bool *attempted)
 {
 	int rc = -ENOTTY;
 
 	if (!hotplug || !try_module_get(hotplug->owner))
 		return rc;
 
-	if (hotplug->ops->reset_slot)
+	if (hotplug->ops->reset_slot) {
+		if (attempted)
+			*attempted = !probe;
 		rc = hotplug->ops->reset_slot(hotplug, probe);
+	}
 
 	module_put(hotplug->owner);
 
 	return rc;
 }
 
+static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+{
+	return __pci_reset_hotplug_slot(hotplug, probe, NULL);
+}
+
 static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 {
 	if (dev->subordinate || !dev->slot ||
@@ -5665,6 +5674,7 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
+	bool attempted = false;
 	int rc;
 
 	if (!slot || !pci_slot_resettable(slot))
@@ -5675,11 +5685,19 @@ static int pci_slot_reset(struct pci_slot *slot, bool probe)
 
 	might_sleep();
 
-	rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+	rc = __pci_reset_hotplug_slot(slot->hotplug, probe, &attempted);
 
 	if (!probe)
 		pci_slot_unlock(slot);
 
+	/*
+	 * -ENOTTY after an attempted reset means the devices did not become
+	 * accessible again.  Report that as a timeout so callers can tell it
+	 * apart from a slot that does not support reset.
+	 */
+	if (attempted && rc == -ENOTTY)
+		rc = -ETIMEDOUT;
+
 	return rc;
 }
 
@@ -5748,7 +5766,8 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 
 	pci_bus_unlock(bus);
 
-	return ret;
+	/* Devices did not become accessible after the reset, see above */
+	return ret == -ENOTTY ? -ETIMEDOUT : ret;
 }
 
 /**
@@ -5829,6 +5848,10 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 /**
  * pci_bus_error_reset - reset the bridge's subordinate bus
  * @bridge: The parent device that connects to the bus to reset
+ *
+ * Return: 0 on success, -ENOTTY if neither a slot nor a bus reset is
+ * available, or another negative error code (e.g. -ETIMEDOUT if devices
+ * did not become accessible again) if a reset was attempted but failed.
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
