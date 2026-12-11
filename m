Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E97606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AaYB7brY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO0MpNWm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2945980E71;
	Fri, 11 Dec 2026 12:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h43VxQLXPpqJ; Fri, 11 Dec 2026 12:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8729081046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990707;
	b=G6O6iLVR/Md9VpjNxxtQOMZhi8Y496YlnjidkN0tComBz8MY/5kBLL/ruAvGrwoUJ8Yx
	 bDzbMzJ4W3c/Z4SVlZ0y8jvg4/hRbmmhR6yopN47CAmwhc+LWiMSw/CzrNTMbnb/rJNyj
	 q8AGtqBlo3OQCVQa4bB9PqsKfP0Ozkpnd1JiPz9rnhla+8XI5XV9B58gqry1BrvCkbtCt
	 gZ/tUEZ3p9yNtYd8EKtpImkyvNgGb5eYNDCBay1EL8lbTqrJYzDG1GLrIHAi41bR2Bbzj
	 3dK5JGxeppczux6sQEzmL9jhAx9ZAaK57k/o1diiHfjr2unGGQ5BK7pO9QsPocyjGLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
	b=UV26Qx7OI6HUrZ3AxvMgvoeHAj0kU8E0JaJM6yEnrQNNF7p+7vrVv/BzvqmRLgUSwWTf
	 duRFnCfxn6f9W2wfOQodvFJQ6SYhoTsF1+7a6PbhtIq/x1FjlctyUapwGflxCwUzSK2gv
	 Wp46C+R+uI1LmpwrvWs3ZsNoDHPZ92uN5Hwi6qteOfrYGL+/ve4rEHGNj7OKdTsZx3nTz
	 +h1cLhbqpBLsR72LRXBSH1BSsQZ+ffcKqJag69E1FVCawTnnbK50qwF1FoCxc5ffsSHMy
	 Bhe67GIEBR9iW1j34WA7x3n19MD8zdMDOLIU0du7rkhBo+kZq7etYMUy+SmCTq6w5mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO0MpNWm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796990707;
	bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AaYB7brYgyAdIucv+UZH4DX283gfRWzuGUv4Ab9U0umuiV3StO/rE91a5xqwdWx1k
	 jUTbDmSWNqerFHnb39fJDQzc3t10XuIll5T8oHhXFYeRLTLDJuXSn6Bjos+HrLmzQu
	 mKA+1+EMEDQSC+j8L5sa9gq0Uq6bXdjx0Bpcl1srsoBmSIO6Ai/PkVibWX+LWV1Rpo
	 azUv8J4eqkcx0lmoZgSIfzi1brOwIO11De/j2vHLkET/1EC1ls1thmvz16PSbkeGfL
	 oLFWoRjUAtLCG7v2vAU/fpZ4TVTwprfMk8h6dqjNJPv6LYtwQ8MpJFIvkw6BPLWI+a
	 QRssk9FQEFAfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8729081046;
	Fri, 11 Dec 2026 12:05:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BC281BF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 017D081046
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v1IijukS2vgM for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5CB980E71
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oO0MpNWm
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com
 [IPv6:2607:f8b0:4864:20::52c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D5CB980E71
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:04 +0000 (UTC)
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce19ef05986so33893a12.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796990704; x=1797595504; darn=lists.osuosl.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
 b=oO0MpNWmlmJhCmIeNcNoT29+0KMC3QBgmnxH1vJP7ooMxz15O3ZJrnElFsOMK1CdPF
 1vTO9n4T3LaQCmP+QmsWrwCXpHDGkSO+FPaMgO+w/OrLu9lRF8/gwt1+tiPTCREX/BxR
 z+ZaEjNB2aFOJfXFPdVM1UCoefIXS1E0P7syhX30usa2rfJb7M96dzTEzJAEWaA14Bub
 9XUTKeaZ8w7dmPMbgXb84fiTX9OVvaGFbsNq8ML5LyDhb5oIHhf5Vi2TPhXoUo/rTYSO
 owDPfWU99g+Vu48DAeZwCF6mlU2ALPFM2rl/6DvuI+IBK37Es8pv9/cPmLOnT+S63MBm
 XrVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796990704; x=1797595504;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BIEmsa/R2GZwWPzkFlkNnOy2N1XGxOcheevf1Lojp0o=;
 b=rWTQ8G+PuDQuijvKDjeV/pzX4afzbWK4pjakxpY5/e7EjU4t5iPMlVxABK4QZxNmfS
 3CTSuJCs1FPVQ9jwyfd/8xcD0rTfsAlvpsHC3P2/Uf8F9YyQm6OWRq7Aa11tM5oaLpXf
 tjYLMkxc4AUxwAeF0yKHha+l6ClTcvWLP/vQZeUkLevihNzfd94kWoXHn0vr532L6Idn
 UVRQNQpXhbnasL1gOYZXTsQNaoipto+tyHH42of0R9EvfjZdREylGQjAlXqhObaKNR07
 GKGtfacS2eGl6tawT+cA2FWUGfGdGALVE9HWe1HAMbVowv/eOyR+PQ1ni2Y58hA9FWhd
 0RwQ==
X-Gm-Message-State: APuU4Z88C8uYXgXZsn5piuImg/DJ4oeKR2nC4tjXt6jnyp/SgyC/Qywp
 BM9k+MIIxaK3g/cvyaxNOQBFzlMfxhStFg1qOSQFEHn9WOg5DAstGyw9
X-Gm-Gg: AZFdTZca82y/nUtmCue2FS2ZRqyM/wx2Utmu8S5hDMP42J9udUFHv6awTLtgFN24qep
 XS4ctdmUDeezG6+8F2Z2FcU3fIP9bZbpEEWvdTmuxTSp3c7oquj44fFKj88rUjG5U2o35OVhrKf
 G7jx3Sq7Expj23QbdY9jZ8XXOMb/sArOGrC9EjMbCu+LO1Nu1a4FYrRSdEihbN92qf4Ec0gGTaf
 OcSl2sN9ac9ipRSmvYRDvUrtzmQRFxsCa7R0RZqxsojFiwZe4e76kGQqwV8+OQ5W+I3HOm/7Dv5
 hg2np0lGCe1Y1y92ttcwL+B50Z9RcCiW2CN9JdLGQgZqfuqq7M+b+ibYekqc1n1krfXdK29aCHc
 hTU/A1rf/PJsnrf+lazzeOMj7NHAf0oZZxF9HgRrZCf9JAwv1B8zOegnuE/cbvqLMj5XI2FOdvF
 b9ElEcBdwE0RR3kMWR3JYHTBfLeyjGC4Z7O1QcoJbReXBtF3jhU5AiHG+vRSJQbW6a0qWGgS9ir
 3vnrid7BLdqYzoUK96/UScO2rwTYFWf9SWDvk7n7JANDMKMYLHERJ4JGdQim8qjlg+ddWfAotwr
 TNR1YsdvDj9b9fErbhZ6KR4MFilQ/yaAHVslQ73IL7mKnPB8DyHCOS7nU62KffRDVAyOC5HQhNC
 uWiwwgT9JHxBlvpkSlurp8yOEf845ETXSBj5gFze0seb58rZabWL7OCRtzCWVufd8PJJIKMqswc
 SI
X-Received: by 2002:a05:6a20:3d0f:b0:3dd:a197:edfb with SMTP id
 adf61e73a8af0-41f339cdcf5mr2411384637.74.1796990703685; 
 Fri, 11 Dec 2026 04:05:03 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.05.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:05:03 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Fri, 11 Dec 2026 21:04:53 +0900
Subject: [PATCH iwl-net v3 2/2] e100: remove ndo_poll_controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-e100-cbs-uaf-v3-2-4e9f8b1380f8@gmail.com>
References: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
In-Reply-To: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netpoll calls e100_netpoll() whenever the device is running, also while
the tx timeout, ringparam and self-test paths run e100_down()/e100_up()
with the device still up. It then walks a CB list that may be gone and
unmasks the NIC interrupt after free_irq(). With netconsole on e100, the
first "ethtool -G" crashes:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:e100_tx_clean+0x8b/0x5d0
  Call Trace:
   e100_netpoll+0xa8/0x120
   netpoll_poll_dev+0x1ea/0x500
   netpoll_send_skb+0x4c2/0x770
   netconsole_write+0x2e2/0x650

e100_poll() already reaps Tx completions, and netpoll does not call it
while NAPI is disabled, which covers these windows. Remove the poll
controller, as commit 0542997edece ("igb: remove ndo_poll_controller")
did.

e100_poll() also cleans Rx when netpoll calls it with a zero budget,
which can restart the receiver and call napi_complete_done(). Skip Rx
when the budget is 0, as Documentation/networking/napi.rst asks.

Found with Sashiko AI review. The reproducer and the fix were written
with Claude Code (Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29f203261025..b312b8cc5003 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -2234,7 +2234,8 @@ static int e100_poll(struct napi_struct *napi, int budget)
 	struct nic *nic = container_of(napi, struct nic, napi);
 	unsigned int work_done = 0;
 
-	e100_rx_clean(nic, &work_done, budget);
+	if (budget)
+		e100_rx_clean(nic, &work_done, budget);
 	e100_tx_clean(nic);
 
 	/* If budget fully consumed, continue polling */
@@ -2248,18 +2249,6 @@ static int e100_poll(struct napi_struct *napi, int budget)
 	return work_done;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void e100_netpoll(struct net_device *netdev)
-{
-	struct nic *nic = netdev_priv(netdev);
-
-	e100_disable_irq(nic);
-	e100_intr(nic->pdev->irq, netdev);
-	e100_tx_clean(nic);
-	e100_enable_irq(nic);
-}
-#endif
-
 static int e100_set_mac_address(struct net_device *netdev, void *p)
 {
 	struct nic *nic = netdev_priv(netdev);
@@ -2832,9 +2821,6 @@ static const struct net_device_ops e100_netdev_ops = {
 	.ndo_set_mac_address	= e100_set_mac_address,
 	.ndo_eth_ioctl		= e100_do_ioctl,
 	.ndo_tx_timeout		= e100_tx_timeout,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= e100_netpoll,
-#endif
 	.ndo_set_features	= e100_set_features,
 };
 

-- 
2.54.0

