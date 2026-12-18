Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AD4606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=R5q6aks1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AcV1hqlq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71E35606FA;
	Fri, 18 Dec 2026 16:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QieHVbZ2MQn6; Fri, 18 Dec 2026 16:18:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1373607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610712;
	b=fRdirNSYxnlrC5qBgwemZlWzs4KUqYhbKroGql5sSTSCJUoNpvDpi5KQK307ezJi2wix
	 fvwCL20NeM4cI/d7N5w3WWFPkf8qXk4ssed0CUBlwByj5RVNzCBGTmjNTun4RtaBype4J
	 gySpqzZe/bH4/Xd1SNL3Hlbh/MYRXvvir2cV82hkZ9g0zEhF8PAq562FIVStXpfH7EK/V
	 CTRRex2pnF7E3vXJFdaj/5BubM5fXPghlC+2UszRBXi/PcN2L9GfHC+QLbrNYf7YJOsgV
	 m0dLjnjTftmQzVlPaYmC4bPMnJMwVIvPbOVfgEcUNzpQrWMt2zSn8eJdD3Qon/vWZeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
	b=QbYIQFPL2k/MO/zCNfN9scHV2V2UB0CCuL51x0D2Gr0riDJ7ql0UjsVnid1M7SD9vBpN
	 vfpS4c9y/A8ow+U0ipfoGUiKxcKlVPW6xvUqkKU8At2O2XAQD3qKr4GRbzdDg5iMcfUZ6
	 JJuFsKqZySp91wYxPv8+rLA0ECK+dTVnvB/7bDu2onZYD445Oh0H1HQ0l/gvWadUSbg4x
	 dBW4BkxccaZjEgnxeRV41EXu9jL69LoHodhKn3vxUDwFWBI77OQZpAlQ+ibl78jD4fYZo
	 iodKAmPtnhWmgIwpjhpSavliPlZQ3oLYnk5rWYGnkMp/y4eMy9lb7FdNdhCjnycFSzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AcV1hqlq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610712;
	bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R5q6aks1/FGaMQxf618dFOiZxMNZ92ZXn0hbK/scNSxmOrxVLBLTb1ea3fMRtshfJ
	 ZCc6lSGYIKwd/cZNVgSBjMuBbanbDNHHDn9e47wQhlSUMoPl9YeCqgWdVJq+CMmTBG
	 2vojoLFZk9lLVMjBzzY+yM2NoGlGSyTP/vASBmOwxaiJg7OQXgkgsJ/TbH0gY7NR41
	 fMTc1A9QghD7MQMBYUR0rZqHZQXUUt5MP+GC3nisD1xkGWyJGFgPdKuqT8bAcCehg0
	 2OeUpaK/GAE8XGauTsEBybYEWh/KHLJxYDPxAQsIIHxGsLqzUZdJQQfKTpj9CU/Yv5
	 5yqL+URTI1BtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1373607D4;
	Fri, 18 Dec 2026 16:18:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E9EDAD3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CFF9160FAC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id thgm71QMiAXS for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 03:36:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B9D660FA4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::646"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::646; helo=mail-pl1-x646.google.com;
 envelope-from=3qaokaw0kaig3m5t0p13uamzws00sxq.o0y@flex--rathodpriyank.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=AcV1hqlq
Received: from mail-pl1-x646.google.com (mail-pl1-x646.google.com
 [IPv6:2607:f8b0:4864:20::646])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B9D660FA4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 03:36:34 +0000 (UTC)
Received: by mail-pl1-x646.google.com with SMTP id
 d9443c01a7336-2f1426c0ee8so26668685ad.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 19:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797564993; x=1798169793; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
 b=AcV1hqlqFFyNG3ccprY4k5Vk73ZG2ahl443gRn18xmkhgkhhcQkPzXjsZxsnuQdzPp
 yDWFRDw4ZjMHLclM5XOBoG32qFoZYWbP7mYHX75A8xuQIkcZqz8DabuCAXdHHeT8kCE+
 X0NKG8gdpNdsKLGVCM2pSA0llTzIgOJKwGqIA9UIEhBYEaMw5F0lSVoVADCHgooNxIFu
 2gsw8FtKYFITeG6eCsOsBAI4vew/lw7HbkP+mb/+7G65gCHTPyb+eDHBm+SSiZei6ATL
 ZaXBjzqMJuhTZxx39/Ul0bpYEHG5QSOwVyTYgFSxfJnrY7a4XH4QrXqaTsXF2T0OmLsP
 afhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797564993; x=1798169793;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
 b=wT5DiG8vB1URCyRcc5Ewa7oPiCUPqI+zPzp951L3s/BStGscexYrJGoF3DVH/2ALvP
 v1fHKapvLW7yOGDy7Q0Ik7XCOC5rYvtp7Mjw1RlM0VbAZ5jC+M/BEn7y1EUbqVdBXjtT
 iMSLm6wQrTVwXhOpPYkNtn28lr7X+0rW9stYjlk2Ei2R6s7kQbk/ejMoVDL5/kLCVrsf
 yBYwbvOPoNAyZF9hHocKnuI7r6zrFNQZ53zG5Jzmot2xwz3TgyR62++kYDTM5LloVAn6
 RFRhb+0zrWholbKT+gA5E5/vWnTW36leYgQS3s033Y1EQJ3odBOfkmMv5BawTBZam0QY
 3pVg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4k/BfBn/kqgaouT9cAa8zY2LkoVNy1dRPKYFMeDvyyqcwDH7MgRm55ci8IRa5LgBwh8fKGhXuK8NzwC4z7bA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGpV/kk5ZPiNWYCTUlrhbsodQWWDnFQrEVp4GRq4neZjTVnJ5W7
 MTJINzl3ebsROHW+wU/emcm/ySmVnAa/wnp82uudqiWIvO7FzPjtZTA5UMGYj8+vphdo6X2RKsV
 FHoOypKzDPSejbDC9KYx3+QaZ3AFCaMA/ZA==
X-Received: from pjbmg6.prod.google.com ([2002:a17:90b:3706:b0:3b9:70f1:b1e1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b96f55add6mr3192303a91.2.1797564993235; 
 Thu, 17 Dec 2026 19:36:33 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:28 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-4-rathodpriyank@google.com>
Subject: [PATCH 3/4] PCI/AER: Tell unsupported from failed resets in
 aer_root_reset()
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

aer_root_reset() returns PCI_ERS_RESULT_DISCONNECT whenever the reset
returns an error, both when no reset was attempted and when a reset was
performed but failed.  Error recovery needs to tell the two apart in
order to decide whether the affected devices are still accessible.

- For an RCEC or RCiEP, probe for FLR support first.  If it is not
  supported, return PCI_ERS_RESULT_NONE.  Otherwise issue
  pcie_reset_flr(dev, PCI_RESET_DO_RESET): pcie_flr() returns -ENOTTY
  if the device's config space is inaccessible or if pci_dev_wait()
  fails after issuing FLR, in which case log FLR failure and return
  PCI_ERS_RESULT_DISCONNECT.  Any other non-zero error comes from
  pci_dev_reset_iommu_prepare() before FLR is issued, leaving the device
  accessible, so log that prepare failed and return PCI_ERS_RESULT_NONE.
- For a Port, return PCI_ERS_RESULT_NONE if pci_bus_error_reset() found
  no slot or bus reset method (-ENOTTY) and PCI_ERS_RESULT_DISCONNECT for
  any other error.

pcie_do_recovery() treats every result other than
PCI_ERS_RESULT_RECOVERED as a failed reset, so this does not change
behavior on its own.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..da557adf5890 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -1912,6 +1912,7 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	struct pci_dev *root;
 	int aer;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	bool reset_failed = false;
 	u32 reg32;
 	int rc;
 
@@ -1936,13 +1937,29 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_disable_irq(root);
 
 	if (type == PCI_EXP_TYPE_RC_EC || type == PCI_EXP_TYPE_RC_END) {
-		rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
-		if (!rc)
-			pci_info(dev, "has been reset\n");
-		else
+		rc = pcie_reset_flr(dev, PCI_RESET_PROBE);
+		if (rc) {
 			pci_info(dev, "not reset (no FLR support: %d)\n", rc);
+		} else {
+			rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
+			/*
+			 * pcie_flr() returns -ENOTTY if config space is
+			 * inaccessible or pci_dev_wait() fails after FLR is
+			 * issued; any other error comes from
+			 * pci_dev_reset_iommu_prepare() before FLR is issued.
+			 */
+			reset_failed = rc == -ENOTTY;
+			if (reset_failed)
+				pci_info(dev, "FLR failed (%d)\n", rc);
+			else if (rc)
+				pci_info(dev, "not reset (FLR prepare failed: %d)\n",
+					 rc);
+			else
+				pci_info(dev, "has been reset\n");
+		}
 	} else {
 		rc = pci_bus_error_reset(dev);
+		reset_failed = rc && rc != -ENOTTY;
 		pci_info(dev, "%s Port link has been reset (%d)\n",
 			pci_is_root_bus(dev->bus) ? "Root" : "Downstream", rc);
 	}
@@ -1955,7 +1972,14 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_enable_irq(root);
 	}
 
-	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
+	if (!rc)
+		return PCI_ERS_RESULT_RECOVERED;
+
+	/*
+	 * Only report devices as disconnected if they are inaccessible or a
+	 * reset was performed and failed, not if no reset was attempted.
+	 */
+	return reset_failed ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_NONE;
 }
 
 static struct pcie_port_service_driver aerdriver = {
