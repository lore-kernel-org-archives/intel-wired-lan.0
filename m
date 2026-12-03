Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6C0606A32F
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 06:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5iVD4N/U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72A0E40AAE;
	Thu,  3 Dec 2026 06:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BryZz8QjrFbY; Thu,  3 Dec 2026 06:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCE1240AA7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796278443;
	b=H31l496dZ5hyX+dH7jM+jenh0/tAwA9dKbUPhGZ65d4rG5Pqj8xv8Xyp7keMcoRYlT+W
	 TZrK4MK0cuyuwB0lvmGoPZxYZCmJSc+yxzrimezfuZM6tCMIwhALwnlBcPIZV+C5eKwxm
	 IfDMCM8GG1BUL5NXht+XDbm6zV5w5hZm6Npha7FqNKucjHbwpeziBra282inKIXRiZyi5
	 sU1LlX+ZQ67hTiYRO6a1OPBx/dyKt/sjfJyY+nUNySw95sCInOx9nRs0n/lpwMJDpqNBj
	 v41G//8EMDLpKN7jboKPIa50tv9rAaJ94iT4f9ZIR85WABlfrUuqYjx9vqOV7MLAEXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796278443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
	b=ije97fDXS4U0iEodq2HejdwFWDOm2TZI5bZz5vyBXACvp93cHA+zEc30dd4WrmOA2MPm
	 H0QywWFBpRdUul4M3E8B9nCGHDNRHmwGhOh3+6+KDOYqgYT0cP91RIgeZpfvnn7nh+Rly
	 kIVhNlSxOAKRcZZgCvia6/go/FrRWGAbP+IuISXRwq7VcDtMrLSoRXRRDfsmtTslB4XN/
	 Qo+vhvDPcIWyOBJ14yrq5MR9FxzwUG6izOrFWXe+SSfVXyqCxH5yL9NIjhmQjsBFkeGBp
	 FF+eJI5i5PjvDk+kzgWcQ/qXujO5IaHUAiwjem/zHb6VYztzlAA9hcuNNHA7ql1raLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796278443;
	bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5iVD4N/UeRajpEiubyuasT3GGdWnIByHUFn9q87U9gzNVOG0iXMN8zP/VPeubgnLE
	 st3R15K14g2Nv80C+Npzpb3hWyUnqwrqBbHt/bcnpvz1G2vIf7EOfwTEjSG64gPL3j
	 D51rybbizpCKvcQAsYNpIOz83m8EdcefvC5JRrcrFV8C0+8EcttvQYup5FrMEvv/0f
	 ihf1Z/oBWO5Fqk4CxUOXyQkN/vn3EjLmMiVnlBdgC6nVXJd+95Tr2/GshPfXbIgR7z
	 CI4XZchgwA74kaGdTq/gx8QRR6D0zkbgMozqWG9YPDt5Ey9MBMFBbqpVEZS/zNERyZ
	 f4O53IcWHMEMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCE1240AA7;
	Thu,  3 Dec 2026 06:14:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EB7B3DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 513F1400AD
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bp1_5BiRvVDH for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 06:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 80E1540087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.169;
 helo=mail-qk1-f169.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com
 [209.85.222.169])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 80E1540087
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:59 +0000 (UTC)
Received: by mail-qk1-f169.google.com with SMTP id
 af79cd13be357-9495d543c42so1350358085a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 22:13:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796278438; x=1796883238;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fvdTz3MyFg/Ftt/i49alKqetlPP8YLRxx5BcRUo0sBw=;
 b=M9IO/4bpy2Sqj+Bs7Sm0RqbKyynVgxFpvp44fvBCV2SAIr+ExeO2VXq1RZeHtnM9xD
 uzoss19N1avsp06zkoG751ap/EAWlRcbBoXi29nDBtL6fLaPFou0VvjKdQ/ir7K8E9AZ
 5pH2pdPfGHQyw5KMUT4St+OqzbqETt6mzOPqdKGpnQ0K9/cWYiQKGdqCJM1w+dv45Pul
 PtYXyGTVR/RnKAhTcEiMaQ3mix8MwY5BEqIl+fDUbdJRRNyQiGiWdJn+LiTUA8flk/nz
 7yGrGSilHE4omWZkCZiCbrNs5uy6/nD+QXNkE3/lYqy3NE3OnT2b7HTNYECUesnhMwQr
 /K7g==
X-Gm-Message-State: APuU4Z+Mu35vbkwDzYE0nb03vmA8xKKYr4jnagRxNTAB3r1mRho3lj3z
 x50wtp6gPrJ6ReHjAPcczkjMQHUED6FH5CrFnb4wedkTShaVSNTpt+Q/
X-Gm-Gg: AZFdTZdfQVozpX4Gc1NnBaIupNLELVQw6AFx7Us5Ath4mN/W1iovan+t4GdYoHnYoqc
 wZImwgDRKe6JfTP8BN7cSVZiyaF1THJsZxFNzB75WKO3YXnE/Pb/Bvc+NGfLrnimeGXkG1MgQOn
 8s4kLGvQBQFQ8crMZ2+cxclYnPVZq01cyHOwq3OzyS1Ecyzenpdi/0UAF9F15qbCygNEvqUocYi
 oIvxHk61sLaDxHIeuj91GAvJlOR3jdrMs71nINMIpVhaMlZk3Yk5Q69Aw6VA8DcS7H59w0MtS6G
 pNpy3ePM7/wb9zZrW3c3x62UBrcRFIkXM9proUGmocC3diCfjG5vPcOHX194wYx2gn8y8sgqlwz
 /4y1zTjv/2iqe3lXD2NWpf61RM0tklyJv8opjG4Jgip5+1NaxFmW4Tot2VaZPVDvU1EokD+mu2v
 /VlgmxKK759nYyRnw2KmFXqHW/u5gdWBVz4vU0nwJ+rI8dnsdt256v6vVj6LOfbtK6cb/l1wAKC
 7oFqfKVhDW1ffqIF/LEb/9vksi/fVG6twjCDH1jips8qCivMM/ME3kbz4iQLjUDTNIfih68GP3b
 M3NuwWDYCqhhDXBh8FdVag2uQjUnHIYVsHXHQyzyx91xx0KcmdqjE+6R+rexRtjEVKD327y8Hi/
 yvFp+uNA2z2bEtHGWqiFuPtDRTznxXZF0+eQDh/nsAR50r4wh0hoQ+5neHvkDa0MxRTJxuRSAws
 Zh3NvqVYyTCNCc3wN8xdBGLRLE
X-Received: by 2002:a05:620a:4606:b0:93f:22af:cce7 with SMTP id
 af79cd13be357-949ba7cbc42mr8041798685a.12.1796278437957; 
 Wed, 02 Dec 2026 22:13:57 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:13:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:50 -0500
Subject: [PATCH iwl-next v2 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-e1000-phylink-v2-4-0a8f80515363@telaak.dev>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
In-Reply-To: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 1ac21f2c18b8..a8ca9bb95a8e 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

