Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AFF606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dlFwfwRJ;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WhetC3dn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDF3760606;
	Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aec0-tPoSKm8; Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 091AF6060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899110;
	b=abg5P+Ra7yDwuOglvSOS/AzZaD1liZ0FHOrlgWZf1dRHpn4y12p7BG0hlTCbrAl0hgF6
	 0VPhebJQf/imD6sFdlMtlpDFiE+yi3fwY25xokOykHDehq7jJ1FO7qfrsy0SN7I9E6YMr
	 SmnAXmPzYLD+4LkTC3yReezHkj2Ee0UpLaNJyeUW/n+6lmr+xVjHk0+2bWmNfRjppjGZc
	 g2695tbKyhF+RImkRfHZ+3xkOoLGjERA2XEJUNRqnOZBeZgbtBTR5wvzg8bnJkTPFNZWC
	 pHC4Sprwtgq9XGWRkoMienZVAjwqip6tEojmyfwBbclP3+6xPJ1k8db+VD023hBBfVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
	b=gyM/hxkpD/q8PiBblPvHRt3RBoDd/pU9XBbKp7Qh0sMBzb+eBpohgyOGcDOjB1YWS4vI
	 NFrTfDcl0oYyalBlAdFKnE0QHg4vEpSU4HIf7YV2pMIq9xrC/EiwjuwZyA08b2hw3D4Tj
	 yjkmCwNJj7SAdukhD17FA2SL2MK4jitTfuBXdafFPDhXZsd2kZuD1CU5Lu3NeLz8pLze1
	 j0rea1e9ghETy0QNyBSyGLmTMYCtIy4a07XZyJIUn+EoqN+52Io+jZBY9F2AHJm7OqX/Z
	 BXWkyBFZOl9aQSJaqYPdqgj/TfYPFC+djSTxTS1JyYCFSaHcjHT1qy4jlfaPLzFeZsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899110;
	bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dlFwfwRJTdYqpjUDfKkm2iPm9kyXpOFYXfhHCmZtiZh4Qlo5vFnWR+ZFz2xyWgwLz
	 77PoFKOYNabmmJ6QGsOCCwjDOD7SbC7IqAm12vu+bZnFM6fksXiPnXCZCH54qkZpAV
	 aHWfBnEdNVC50uDahzHXDPAM7dgZfNAHvaeUbyFeNzKBn0WABTvaiA+GF13s9tV2md
	 Pq3Bq1Xd+PVME8TAzI96ATHH9QboJ5zK5dX0s2/nzHwDgL45JLCfZCHfedRq7ZrPHI
	 V1fOguYAEuSp7GAGOzcNmkbZY2h0VQaQk009uAvq9HUJPbj8d1JZt+9HGt7d7Qan5c
	 A88JH9fJubKsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 091AF6060B;
	Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D2583F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EFDD80A91
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oh_ywRo8pHQR for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 020C480A7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=dan@cryspen.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=pereq.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256
 header.s=google header.b=WhetC3dn
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 020C480A7B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:33:52 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so72676665e9.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 01:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798709631; x=1799314431; darn=lists.osuosl.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
 b=WhetC3dnotcTO8HUXPqxJt+euushK3QnaMArDQgFzuwWO1Sy8y5ti/L9nbKriaWil2
 qfMqS26TtaV1JCOL7wLWLy2gE2eFQcput1rk6Dn2NNRtw3Sc0CqPGP6FWxTZ45Ukni1y
 uTKdIleOeFRVhTSTExgPvJr3CHOqPRZsqHi2Kqq2+8goywXeJuXwtDUhsawOsmz4ND8B
 1Q0UjXyGDJ5xPEq3cch9OkcmsrnxXWI4DKJNOfd32jt/obZwxXOmi0tiGEN4SmGzCR14
 nOP2GkEZPiu/KfbTTga7X7N3+wS5/UNNFRtGPQkVZXioMoKW/fmLSmc3ibb+ZQ1PjyBe
 sMyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798709631; x=1799314431;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
 b=TgmZlHAHSnJKaqfdDCYkMp9ToneoYjzBicNIVBDfyMf/D2VkEE013Uy5imEOeW7M6x
 +UdF8glT79RsYbooE9OT4Q82ohiPyKSIc747uTpUcycL/6IPjSU19hkAVFZGU8psY6/S
 gGLASUJ+rcgylMcqnzggFwBe4B+a8dMu/fl0vFxgNXDUK9Cn7X/KMsOglqOkwe/4MxZB
 Iubm97Jv9Hoi48qByqwIqPAlannNNb+3SlO05oOMCi+xaPZdoo/Ekl1j+brYqyznCNEV
 0G3owgYC1O3u4URiCgrqSvgMCOS3D7mTWsD6L/LMJZvlzGliSVo+QycSgoO7pD5teu9m
 gIDA==
X-Forwarded-Encrypted: i=1;
 AL+hErH2OcR29/FLT1FkF9h6DCKVysR5pZ1ypXyJ/KgXxzHrjwb4AZ+EViswfg4QjZ1xW3XIJayk2EZROrJmmTlftEc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFe3dZerTxN5vD6ltmXNsqVePhXvMWpFqDcEk9NvPVJC88VW/ay
 IF6JZ/qR7UzBP4T1ULn+38QX84QoW36hBxWUGMcTWkoBdP6Loiy98HKapCV0Q+QhxOw=
X-Gm-Gg: AZFdTZeYx3coon+rMThv08c9vNEqITXA/ju5NiIvcatYvTgz1pSuJuL2JAKyTpoTg7G
 2/JjOIluMOxSQcTD12xsjg/9ccYXdOP5Bmm1Yv99Z6r4SID8bjYg3nXQF9PkUOP567QQNxzWQE7
 OHhlC+g4vTpo+lIxOy5JwRVCnBnVpBiJWRfnlsGPZo23tgiMQHdOu2N511aH8qNgnjJkk4WQKja
 pnpJhoB++X1W75rn/wPbKr88uGWaIg0x2EvMDKyTlk5fWO21juLL+JH3H6W+78SjWjuBfV6u4J/
 JA5E106S59SOsyIRepLEO5H6Kv4PVjS46x5e2o4iomxp3S9GWn6vtOkjN8W1FfNSIu49/fuXWmS
 2dczhPZeQWTNxrSbWeFqxNaX0uHJZcN8RopRo2+lCO2DU7JIrMN9dtro1d490pJ6rXBMTJ6qIIW
 pFM7yftY8OIXcENWxGYvRNq9+I/vMgKT3ce+gehQy2nBCB+sZ5HKQ7PC7rmck3rx3DSugxe1F57
 IYq94uxq0YyLRSztqavrW+N0SQUKNNT5z3hPHyTkHBZRf+vbzYdM8GU6J02KS7eaad2EtDyv4Lp
 mKQmbHvsdITojt1CMF0ahUehU4uMq0t4rPjvTbqx
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id
 5b1f17b1804b1-4bdcf8ba039mr397975175e9.30.1798709630670; 
 Thu, 31 Dec 2026 01:33:50 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdadf61d5esm941859455e9.0.2026.12.31.01.33.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:33:50 -0800 (PST)
Date: Thu, 31 Dec 2026 12:33:47 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Faizal Rahim <faizal.abdul.rahim@linux.intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Chwee-Lin Choong <chwee.lin.choong@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: [PATCH net] igc: fix double free in igc_xmit_frame_ring()
Message-ID: <azYhe4Qu2S9IWgFA@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The skb_padto() function frees the skb on error.  The out_drop path
frees it a second time.  Set first->skb to NULL and return directly
instead.

Fixes: 17643482e9ff ("igc: add preemptible queue support in taprio")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153bbb08..69037b325d1 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -1693,8 +1693,10 @@ static netdev_tx_t igc_xmit_frame_ring(struct sk_buff *skb,
 	 * padding bytes in mCRC calculation
 	 */
 	if (tx_ring->preemptible && skb->len < ETH_ZLEN) {
-		if (skb_padto(skb, ETH_ZLEN))
-			goto out_drop;
+		if (skb_padto(skb, ETH_ZLEN)) {
+			first->skb = NULL;
+			return NETDEV_TX_OK;
+		}
 		skb_put(skb, ETH_ZLEN - skb->len);
 	}
 
-- 
2.55.0

