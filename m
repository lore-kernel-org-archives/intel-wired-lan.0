Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C05E6085E0E
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4sWEAeYA;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YHSn4eik
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72B6D606C2;
	Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CJWOkv5aDdIK; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9F50606C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878397;
	b=IjeswHt9RvgsaQ7HS6/5pb38/Pmp2KOMHaFWqIJ9HQ+Pu174eqLO0wDb+ppUy/ms1te9
	 4RX+V/5f2XO/QcgJO/7jTntKCz/Yp8j/1CEDJS975liWhvDj6U45ORJS2D26Wringfqo6
	 1VWGMBQZumejgXKdC8t9vXc0nGWhGrstTcPM6WvhtRN7RqBusKRFwtBTA+GWLMuWod0v0
	 SAjNvsfBDF11eLGPZVQPK9TbTJAyMZxoWG2n8deQyHvD3yFfXjyWzPcglqT+tc8TyKKon
	 uFP69AhB52tiXGQQEbprqoINn4z8KJ4w0ge2nSBfRsWLZss8ECw2IhZ04OPCLztYEhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=bHsJKDBEF/jfEGbKpyk6/cGm2KriRxCAUIEGrIcMxdViJfWFKoXh9tuKuLhwnVrocMCm
	 yyw25n1kPYzFSQ5Jx+zvCeZlVMAJgwnG6EQseT6UGNvVzI/cH3PAAPdInZxgzbpMzkfLJ
	 XV5I7sVy2Ezp9MMOLDjJMJUf5RFdDxn8SNkx+yc4x1dc93cCFLWGOL7CrC9rE5iCWosi2
	 YjwdbKil9Ugu9WzWN2ODexpb5LVL5DwOuNt3pjicK+sJjL1k4E/UI4zj6yU1oJgXhmyU/
	 xygmIQxpvafaLd8zj5hP4N4JxrdX7ygOYU+IOREQ4zy6tr0mKH9jnhY8FON+i/Zo4PQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878397;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4sWEAeYAIOf1Z7eAt7jn8YAKtF3DUWsHD7c5t+qSsIuSGp++ERGl9XcDjpDIRwrNe
	 hHBGtnmgAvtNbM2NxSh3aVzWu6eCDCEgul/xNKkQBTX40oGr1YspMyyEjlhFXgIuIh
	 wtfgMoUqMD/12S4/RzeQqi+670i1EoqNb+hY7Fm04Go4OsjRJX/ako/+HU3hhl6deJ
	 yyepcyNh50qqKPQAA85cmIMTQIzXP60MbILcFslN/gVATzHya2pwpZHjHROhbADznk
	 lMsASCigtSj+8MeeC4NPyM6y2VYWCye6ysvYoTfR3xmIe82ZA014IpwbvFK5/8tf8h
	 LaBx2bAdxvNOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9F50606C9;
	Mon, 21 Dec 2026 18:39:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 65A836C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B6BB40150
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wwl8rzOCsT5 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B83A04008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=YHSn4eik
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B83A04008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:55 +0000 (UTC)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso12800b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878395; x=1798483195; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
 b=YHSn4eikojFq6P1ItlrLZGm6l8KAg8l0UyCV3UnbdGEluUd6QiOH2zwcQUwrFrDc7Y
 6qelA1+xPJl/9dJBquNWIiZW+yHhNSFTH29zYno9fgySI09vjhP94NSGN5HdALWXacIR
 b5hFiMnvZyO5RLL2jp5zut3RUfbqf591Ti81Jyi/f7NMPF5PGy31eLWAUUh7k8Bmlc9d
 kW0eS6GDoOvN6YdPjwxSVManmUoy5H4bYyr0NKa2Z9GBiknR8MJlcLwDA0ajKE3UVZmi
 UwxtRAZrp7Ukz8Z6fSh/zuO8uBccD0f/97ImOCJwqnVcm2MxGnuJLBfRRhVJJnFf6r0r
 Xkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878395; x=1798483195;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
 b=ZzFAt9khw3yoWyD7Gi9A8daobJmWPU0OK4oHzkRIfD16wUZHdD4lggkwuvyfy67Hea
 xByH14BbDbqgVnx+yNFw5kIDrx9SiLHJqYA1MzBpCIPo01Ex+J1s+gI8qFT7OVLPWARb
 yZiOzmW7/LEqvbWZmroMWmplDWzaB+RDxw1sywypqa2nr3l7+4yAef50/TUpK4II4CTT
 VgERig5xXbieAuQ4kVFzhQZLzw+EPyVWTmFVe7rwycE8v2sQghRStHHmG0IfpoGK+9zy
 bFNWkyEOBDAPJ4C/lCziBSn9RtyGi8NNsKwmtP7zPQKVIXRNSLWuo6abn8wej/zMu/9H
 9/AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEoGTHySItUwbvQhbFfzdTyFw/KWG1IRhFoDwYKFjHMfiAdxpbt0/iLN53Dyyc6JFm6bprUQ0jBarYjKTgwRfI=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEXuiCtLohS9dniUR+NM377RBQq1aBCyJ7MZr6CBF5UalGzMS7W
 KZEjgWc/hq4eWV1J8PrjuhFp4n/vpxMIHMcbSl03STYK23YonKkAKTHSWvSBhCmDG78=
X-Gm-Gg: AZFdTZfztVOK3JKvyHNO4qkY7HWWQouUtdRQxxtfRfRe/7nKCaBR8Ym0qY4GLZ/AEhr
 cehjymH7aCnJjIp68QuxEDHq/axgjtQ0W49xJaZfIgca/87Mj591RsNM1uM1ixeFbdwLUblhmgy
 ZNPd0CCU5ZodI/EOC1NPPpCGDfkyNVkj5LPLDgao0mqwNMCl4cNdy7UP+mHt/micuOaYaBgLI01
 9kIDG7rVU/7jzCjTNBNwwOHdl33PJdZ29kZngeLmPSbBXlnhN7dvOcQW1vRaOvInrX7o03EOVgA
 J4ib6440hT1o7h6t8549BHTYYrl3Q9mhiB7EwXT3NyjIsoxEgrnY1wAq24ubW5zdxF1pxnWqncP
 Vkiq7fHj6yYfK/qVUAbNDHjeCtgEeQJBxUTUKFXmIY7kQFaYij31nWmnkL1/V+hXL9rzFm5it/q
 QzleYZSIP9fbSnk6b/2YtdNnwt3ukdtCWEhiE846XXYy17uFXh/kY/xm+9VEz9+uDc0WV+FphQe
 9zAN77aokp52DcMNJEqNQaHiaZaipT2vZhSMdz64kioW7wvQC0s7hBHhsHjC1Q+zWi8f3nOZRdz
 z2mwPbLfmwblrWzPh8H8AmykyytOhbsQ/atdkniBkZTL+GrkG4FNRZ/y5neUQCR5XFHzPNAZq+6
 nLh9UWTWAwumPEg==
X-Received: by 2002:a05:6a00:2193:b0:8f2:3cc7:2ded with SMTP id
 d2e1a72fcca58-8f26f646621mr452009b3a.15.1797878394684; 
 Mon, 21 Dec 2026 10:39:54 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:54 -0800 (PST)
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
Subject: [PATCH net v4 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:35 -0700
Message-ID: <20261221183927.15351-18-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

