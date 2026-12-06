Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF7A606A692
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 15:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1qn0y9yQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htLiDVRu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D26C605EE;
	Mon,  7 Dec 2026 15:29:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WVzqmmfLWFo8; Mon,  7 Dec 2026 15:29:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C57AF605F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796657354;
	b=c60P980NAkfV97os9kRWXjXw3cZQWmtN+re2KdD9SrzQq3S0seJKYFIEzrJrZ7CMwtLB
	 KMwCTEEZfmq954936v03qr0RNgkd7sN+KEmeab4yJS7S/ppae7Z9B5w2R5Qe+tgx41CaR
	 gJUKrcVm9LSg7vI6vSuyn2LlrUSMoTJ1kKAGhCOP6UnMrPNxzi0lcV0QXqtDMk3qH7HrG
	 jUDCLkHfsg7RnPHJAv+NkOmytocUZllnWdITep+nlmHFhnWh5iOghjIsky3Yf9tqhZnFf
	 y3l1O8bmcv2bNIGivve3UdYuk53RVZao2ii4kxshApG/znm1p9wQyoOIG6TGuxyB2AQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796657354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
	b=srt6OdgRQ9NBb39CM/RX27T/VTqHr8wG6JTOGkO429DeUHxYvbw0JypQTQdqR0r+Ms4m
	 EPIPG9SpPZRGQ02+RSDL+/iYIjjLVZvXFgUexPOY49uYtlK3igWczYxQnvp8PqVgpvkAQ
	 0s+GrZ2002eP5UL9IwUSz/Xb/kzRJyBOOlfrLa5dP9bYge9TREtnjJatt+njVnW9ohmnG
	 tEAZ8xy2QR2l9//3wSyVY75cDZsG61Xvk5EybOPEF//A9GUoePJAvduWFdUv9UDFRV6Z3
	 GlikoHi8xiy0lWLe5a3fni1al5b8bshbnp9R/6e/cUb2Y/ioeZmFeQrXxBWc+GX+reQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796657354;
	bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=1qn0y9yQ7JmR0Dj+rW6kmQlh0eSncWkGOfZQRMzAVc/Ses8JCY6IJ1/qacbDQ87lN
	 KFywqZiulwbzowIvB5qmmHrkXH8NhWitfrIISYoIFRDx+wmCYHccSLZXsqgEyQm+X2
	 2OzqV6Prhw4GZMx0a6/iqFyZWryQYue+dwwTTe+X7UnkXk1ex4erRPdQZ9ah5ZxeJc
	 iJm+6oiA2JleyjTCDvOp67NNvm93H6vbNtEeMuTN2CXD54bNMStgv47AjX8x56aiRK
	 kZaQYbPEQkUpju6k3czlBDmvwY5rbn4/2AjRsOoIUCiLxg1hlLLXc0LnS+ruf6mfZ8
	 dXNo9DJ/V117w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C57AF605F1;
	Mon,  7 Dec 2026 15:29:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DFC82784
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:12:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CE9B640715
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:12:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7CA_bevLjgxs for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 03:12:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 121C64059A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com;
 envelope-from=0xbeac@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=htLiDVRu
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 121C64059A
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:12:24 +0000 (UTC)
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so2477294c88.1
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 19:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796526744; x=1797131544; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
 b=htLiDVRuWMY0/NfRghvr7wZ4Li76ApjLO8uUkMeYEaHu7Di2IAyauUkH7NZLO78/XY
 BeDvW7pO3wvv3PzzFvmaqMSHcL1yI3DHzlmdGiW0w/VkkeKHaZbtXB5DZJGnQycX1hvo
 yLSNqN3JHGvLb1CUmlWq0xGOZ2xwcbRLRhhokezzy6wNzRcgAYHBxkTrlSlKmXeTkteL
 tTO4do9pxNNTfpPMEWyiDkjNOpLG02NBoTkmQ8RTu4Iol3NQoKCHZhOv81nG1CRH3Dki
 VMOcD5Bh/YWMo5w+aDAK2RSKt0tc0WUYH3hjfeUldKJmt1E3hE06ARAcPA418fJxgWcu
 LY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796526744; x=1797131544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
 b=XEJMlrb2DBVatlzhsq2gkO1TjER11Mi+nB6zMIf0dsstuHDkbvKoTYIi8gqyzHpgLw
 tjeexApHc5bxj/6HvrODRG3BiNXRWb1wJOZAptWddhweAjXHrIKyNee3gBAABDIZHBU9
 uVl85zeOyDK3radd89hdTtsfbv3xBecasCUIZGJYznp8Ov8IzK+8I5WYM+aeZhcxy6nx
 I3EZ3YPi+Xw3LQtSj26A2+rgpxUZM6GZpOwgpjLhdLiRN2IFn2IXCdxXw8myVZIJnOHP
 mXyEvuGX2i++I5pWqiixkZ4TjZ4pQ9OMeM35TGKDDBF3510UKrgrKWOISuSxz4iM+QW0
 H9vg==
X-Gm-Message-State: APuU4Z9x9jCKQQa9sfb89M0NqsTMr/8IytAm9q6OPloIeo4jvHniHoj8
 tskAYrblOg5BSKTblRUhMiA7M68cNkjVL2gnf//ttiCs2noCsB6HabrO
X-Gm-Gg: AZFdTZenmC1jqjOCiROkmRkgiheUTiJuo6sH4rNFNEezWq8KoWfiCi9uv3mqKKp57kg
 TFJO4RjshunLm96ipPzTG4/TdcLup5lZsWguTSIYueOO+5r06tX6VM03dFVBv8vzTwQvvbRjDyN
 PNUT5C0OQVFEqumCi2lqYJ5xO6tGXdjISvdLX1++Z+cWfEXPd+j9ImiKBwBjZrb2+RIFHeMNHmS
 S5MmwnrA5TH7KIaM5NYfwfMAsZDGCHupdkO4EBI8I5JoanPwDlJhwPrh9ycr/JCFcSmGRZs4BY5
 CBFemroorAHUS9KJ+nSZIUCb0Yl+HFCMsaf4t6ygH0x6NRNPT2LuWwbKCrWvPJiAqn3zGWweSfY
 /NE15fxD4yXCon8R+K2fUOAArdvdaTf7EC96/mIF+HX24fTG5j3dnx74SEivA6dkGUtcEIK4Pd4
 ZDfu58V85+wC6OSsAvwIs2wzFiFXijjHe60Hcpz0kkIBjzlvfIcjq+Klh2896LImEzhNS4IWfaZ
 l6IELJhrvD+HW2GpUwWrwMJTMUjndNPwCqGSjTQ51v+Qlh49C0fQNIMvt4Di71gwKkSlK+mCktZ
 UD3FbfALGJD4wRmk2rWA1r1xpuDqVjVQfiWOGrjW/h/hRA==
X-Received: by 2002:a05:7022:150a:b0:14d:c7ae:85dd with SMTP id
 a92af1059eb24-1b5e6645a46mr1515038c88.7.1796526743903; 
 Sat, 05 Dec 2026 19:12:23 -0800 (PST)
Received: from dell (180-92-19-142.tlp.ne.jp. [180.92.19.142])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642de41sm19899995c88.3.2026.12.05.19.12.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 19:12:23 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH net] igc: clear tx_buffer_info on setup failure and check ring
 setup errors
Date: Sun,  6 Dec 2026 11:12:15 +0800
Message-ID: <20261206031215.2280320-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 15:29:13 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In igc_setup_tx_resources(), if dma_alloc_coherent() fails after
vzalloc() has allocated tx_ring->tx_buffer_info, the err path calls
vfree(tx_ring->tx_buffer_info) without setting tx_ring->tx_buffer_info
to NULL, unlike the symmetric error unwind in igc_setup_rx_resources().

Additionally, igc_request_irq() ignores the return values of
igc_setup_all_tx_resources() and igc_setup_all_rx_resources() when falling
back from MSI-X to MSI interrupts. If ring allocation fails partway
through, igc_request_irq() proceeds without aborting and returns success
or unwinds into __igc_open()'s err_req_irq label (or a later
igc_close()), which invokes igc_free_all_tx_resources() and
igc_free_all_rx_resources():

1. Calling igc_free_tx_resources() on the failed Tx ring enters
   igc_disable_tx_ring() -> igc_clean_tx_ring(), triggering a vmalloc
   use-after-free in memset(tx_ring->tx_buffer_info, ...), a
   NULL-pointer dereference in memset(tx_ring->desc, ...), and a double
   vfree():

     BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
     Write of size 32768 at addr ...
     Call Trace:
      __asan_memset
      igc_clean_tx_ring
      igc_free_tx_resources

2. Calling igc_free_rx_resources() on an Rx ring whose setup already
   failed (or was rolled back by igc_setup_all_rx_resources()) invokes
   xdp_rxq_info_unreg() again on a ring already in
   REG_STATE_UNREGISTERED, triggering WARN() in
   xdp_rxq_info_unreg_mem_model().

Clear tx_ring->tx_buffer_info to NULL after vfree() on the error path of
igc_setup_tx_resources(), make igc_free_tx_resources() and
igc_free_rx_resources() safe for re-entry when buffer_info and desc are
both NULL (checking xdp_rxq_info_is_reg() before unregistering XDP
state), and check the return values of igc_setup_all_tx_resources() and
igc_setup_all_rx_resources() in igc_request_irq().

Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/intel/igc/igc_main.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest via failing dma_alloc_coherent() in both
igc_setup_tx_resources() and igc_setup_rx_resources() followed by
igc_free_tx_resources() and igc_free_rx_resources(): before this fix,
KASAN reports a vmalloc out-of-bounds write and null-ptr-deref in
igc_clean_tx_ring() followed by a vfree() warning; after this fix,
10/10 iterations unwind cleanly on both Tx and Rx paths with
tx_buffer_info == NULL, rx_buffer_info == NULL, and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/net/ethernet/intel/igc/igc_main.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe..8dd5a7196 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -281,6 +281,9 @@ static void igc_clean_tx_ring(struct igc_ring *tx_ring)
  */
 void igc_free_tx_resources(struct igc_ring *tx_ring)
 {
+	if (!tx_ring->tx_buffer_info && !tx_ring->desc)
+		return;
+
 	igc_disable_tx_ring(tx_ring);
 
 	vfree(tx_ring->tx_buffer_info);
@@ -384,6 +387,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
 
 err:
 	vfree(tx_ring->tx_buffer_info);
+	tx_ring->tx_buffer_info = NULL;
 	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
 	return -ENOMEM;
 }
@@ -501,9 +505,14 @@ static void igc_clean_all_rx_rings(struct igc_adapter *adapter)
  */
 void igc_free_rx_resources(struct igc_ring *rx_ring)
 {
-	igc_clean_rx_ring(rx_ring);
+	if (rx_ring->rx_buffer_info || rx_ring->desc)
+		igc_clean_rx_ring(rx_ring);
 
-	xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
+	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
+		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
+
+	if (!rx_ring->rx_buffer_info && !rx_ring->desc)
+		return;
 
 	vfree(rx_ring->rx_buffer_info);
 	rx_ring->rx_buffer_info = NULL;
@@ -6150,8 +6159,12 @@ static int igc_request_irq(struct igc_adapter *adapter)
 		err = igc_init_interrupt_scheme(adapter, false);
 		if (err)
 			goto request_done;
-		igc_setup_all_tx_resources(adapter);
-		igc_setup_all_rx_resources(adapter);
+		err = igc_setup_all_tx_resources(adapter);
+		if (err)
+			goto request_done;
+		err = igc_setup_all_rx_resources(adapter);
+		if (err)
+			goto request_done;
 		igc_configure(adapter);
 	}
 
-- 
2.53.0
