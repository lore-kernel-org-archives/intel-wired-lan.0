Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADDA60839F0
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cUbNdyq7;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=aRtBJMIr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D634605FF;
	Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u8gjci_MQnAG; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED2C360698
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878395;
	b=fr50Mg0pvG4RaZzsSYiKv1Hnfzo3np+bLGhY+bvHdNo1sMv+WK3HdDpYDpL9yLjaIOxm
	 X/KaUlNGrvjYM+9Do/IWgprulIf1hIr6NKUeBaGVCGMfN0ry9Txgwq1rNyQ7upHLGlkMX
	 tTdeHB115EI1alqKFHDOVBDuAloAUzHkKhTihE7R+2OFhC1FH/x3L8GnsREY37NmH/YS2
	 P0OnoWjgSLislmjZnl6BplGoJKBgWQ0vlGb+OPAtNlCKraVPvHClFQCssg/SF/0ncAnUy
	 T16xDZe2zyd4SrJuOV7zouoW2j2ZxnhPYHKuWZa9A/vEGrXV0NjasZdYkOv1Jk/bkKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=FpQIKlUhbbesWnDYkzIeWlv9Vfy3egDaWa6mjxSD5BZb5xLCYanDUjxT03Po+ovck8cP
	 5jZUy7jtek7xtAHb+3hw/GOd2v3qnz+B31Q8qKNRjRMKndMu8nWJdnN9MmcEZDfV1jghb
	 Xq0Se014u3MXf9j9r8+5S/VEF3CJlOUAnbowQn0SRf1rfI/wL304det5uVV22JHwDR6aw
	 z8N4cj1BmMzDVB783Gx4VfWAeH0uzf9ygtVh9iNNVsmxM0K1iF4mweNuce9exktwTo7PJ
	 TtmwXwN37PA3LIa3j+hAsLQKoXjOVdEZk3meImcGydzUk9AlgPHA96xonYe2AbY/pUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878395;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cUbNdyq7RV/phgcwjOKzrnOFjr1x8oXXpIZx6EJjPefqdV4tXPrGb6cpgsrf1mbHl
	 1vhLXjEaIuMrIn01gK4m5mpiGoIMYYXwIXI2YhF5DaHKT/VjHEzFHocATFSR/t4bO1
	 Mi6+OLPiFaZHrilgc9YRKNz+hxkPbNMlNyNnq1IjXfOXcRv3tURZVunCsckt1H+ZwJ
	 omu8BpLv6oogH/MjH6aVfxCCtTLBdiKmGWQVrDo/Lqve1/LwUwvpQDBP6Zz0zKlTGl
	 Mno1eggqSI8IGcpxBav7zGjxrIsF2QnZlS7jc8tPV2hHP9C6eteQi2T0e43gW2cNAu
	 h5NBL4Y35yaoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED2C360698;
	Mon, 21 Dec 2026 18:39:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 52B742F5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 44BBE80C8F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sy0QgTI3xAsz for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B3AD380C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=aRtBJMIr
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com
 [IPv6:2607:f8b0:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B3AD380C67
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so25415b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878392; x=1798483192; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
 b=aRtBJMIrAStqp3RI2GxrTIgme1txb8QaQ9qika8lwDZhDg5vrsLZxZGAUmJfM956tQ
 7fTUCryiPhLXerjIhESnSiOcHgqBoR4LoRpDWsUiaI+lVBTqmgF09pPZj1idNVeoiUvQ
 hs2LaZUtryiiIRd7xYcM55yHXs9mqoyFKKAD2wBqc726vpsEFZ/ibvnw8wVkA1ABXgEA
 EL3hkWC7eB1HN4Cs5pC/VuWM/Gn0SanB0HRFdGkLscWtxu4FDTYvuFtnt/0H3rujuHIn
 iGqF1cgl056h2hBpXTxYnsK70MiN22bAm5YvFUeXTGGxId7WnVbUTGV0soVOV4lbPmZb
 cKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878392; x=1798483192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
 b=FMVtjBdtpBa8X/k32ZjElrfCWb6vpEO2hQ+Brqn43CRWqreUVJBqsOzRSmmZaDtcT1
 po9EV6/cdTSHHrzOGV45ywcvzMtgDNMoSzwTCOymJpHvGtrbKRXmX88YXIrXays3tdCK
 nsliTG6kqkY1ijSGC0tKPiwyP6EapOsXxTkZ6Oe89XnYQ9UNXPTSdfZ2U3AEtdrQnxez
 ZaMHUZ4s7m4nfRX/S7M2UrYvHQmMAUOCzGu33Esc8n4ykNWZ2Xec3EBeK81A9lJeGE1F
 +wNyJyZqyUsWxgz93PaAJBwCEcfwUJGGPII2FTwNsrn2XrHPzh6pQxg1v33a5nYOVFOC
 ycxA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ8bxxzoZtueeJWAw3gTFFksrLsz5S+XpP0zpwsBVN48XhiY8HBBSZm/Cc6rfEnqk5HwQUZJllgjsYnwEcuPg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHpIFEDkmnUh3vrqdVI5J8nEscuUU1Wq4RPRdQaUqBLaUHCwMma
 kseX6Fj1iM/tqeZiXBgV8EiZq3V9lP5HGcltHsSEK+j9veEVWK6jndlTCY7zfZIIoME=
X-Gm-Gg: AZFdTZepwXiNNr1T7BzCRO93q3uXHxPa2yeSTe4OOMKdlwPY3J44CS55i3I6bZe3uOr
 odimSTFmXDx8Q0s9VKnacjl0TcDO8aV9XI8LKEw2t8jDfe4ICQYTaewa7fixqS4zF8gtwe5K3iS
 d9nnMAtoS9HKJfR0kPZqgp0VKXsEcxDjDlxro+Ufw5thwXAPyvm3AhP3ZSLa38QUqT5oimmWkXv
 1UfgWpB9yeXMcJKZYSq7R+umoxbzKHbbGqPOuhr9hosuEs/yFM3MMf4A1lAmyjAHbli30sxH3xz
 F0S578g3mzLFdq8qMKAY+SozCHvmE5kU1+diETkljKh22Ywn/kPcY0OC3TSwk2Vr7wwuONT3VcW
 37pBo0Q6CkV3luzbE4FfVAjUFISz1R5J46/28UDUVUn3QFbDlumpqaHARsNyLBwJQhrSRNBRnUZ
 AsNT8agpBlCi0pybB7OzS8jGm7OclPgyiSSbMviOJoXFZXoOaWKAppoobzNvgkVBhLVv34vrj/Z
 0/tKY5cTRwuddwNLvAVQwKRlcNxvG2cd9PVcGkCaKdC/+F41FSku0Dgcm7T4Gxzm29QH5iMqoF6
 Nwi288d6RDNWD3DpfH5tVUJCtCM0xnQVYioQzWd0+VCmwl271PzVAXncuOveTQvybFj/cVQs3dg
 i3QDDQISDjluEDSubjbqg5yD4MXOxf5BCr5PM
X-Received: by 2002:a05:6a00:348d:b0:8f2:3c99:cc7a with SMTP id
 d2e1a72fcca58-8f2460c9eadmr6725385b3a.12.1797878391777; 
 Mon, 21 Dec 2026 10:39:51 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:51 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 5/9] igb: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Mon, 21 Dec 2026 11:39:33 -0700
Message-ID: <20261221183927.15351-16-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba14..b6ccb8b9d88da 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

