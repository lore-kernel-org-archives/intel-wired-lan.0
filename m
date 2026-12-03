Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EDA606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 06:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NP1ZO+6B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 653CB84523;
	Thu,  3 Dec 2026 06:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h68YozY6ng4U; Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 818F684545
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796278438;
	b=LkXjhkuJyUJpW9CGPFdih70hht2NUl0ZOFkRE69kDW25Y6uO9jkqtaJI9XQ8omcXeSIN
	 ngaNF9mAL1KyLWKswFyjFofJS3GAs8Yo/DoF/9AjjUtJRS3fzNXmUX6qGLE9bn8C/xgrk
	 1qEO9zTvGKL86qWTLqqKzJPlxKa/LCn6Zt4jPaUecFjksQQogUzWTKXlTw71hsZa/kDuJ
	 4znGX33V77me0zb0Rv4FujayRm2PJuqVe2TROzEC88QGDEYHqduLiqtb/bZWCu34sB4fC
	 HjACUntjCcE+IYeaSTO3WhwAiKEPLHPHsG5rHewC+KT777t0OdMyopg8ipbRaDpsGpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796278438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
	b=NRsDh5vFMw8MmVvV2OPic52i1VGoxRA3VA2/nIXyQNMsROtFjP75H9M9ALJQNKYmfqAS
	 u8MSuKcHQ6K7/mW5p2PnzyY4FmApwpeXgHcPcMK9ZKqlqpcy+0A+dARQpZiy2BtzWc1iO
	 1Zphsa0+4w+7ymdl1QqqG6ru5x3pGEM5kLycQfYSjG0uTrtZCJYrtjfvHv2kVUGqEpJ/E
	 57aPNB360vCji+8YMhZL9K0/p51ckIOCc73bgoDQXMJEmFnX6+BpWdim98+YmfENabhxr
	 t0c6250xKp/k9E2wI1hfOVhJd0Aqo54pp8P/ztc1VC3SGoXMx4c5BQWdroHsE5uQCNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796278438;
	bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NP1ZO+6Bx6ntgs/EwxXp7hrJVI1zzbq9Rub43ANo8dXpcbLz5QoQ7ro4xXVaL9O9H
	 +uXakowOfK00I/KgEl18TV1iX83+9vop/jO88/cDLrBR01CvpQ4n7K9R1ifh7B9/Lc
	 MNNIfoefEZaZ/0dFCNEVMeKOTC9Cp6U9DvonnJenfSNH6WRAKVSkAqPDmm2RiiuPeU
	 dWOFkosRXL3YtLceF/+IAYYfdbhRp5xHwLDtbr0NfPGrRsAeasjL76QyVSvnpeH46N
	 +dzrlJFzH1y7HrAJKBY1Bd6FMwT1q/KPmIIPqxwF0o6uktrozstYYKvkrufDgsEOoQ
	 CeYSDzKHp540g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 818F684545;
	Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C2A3158
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6DDA9844E9
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZoMjM2S9zYt for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 06:13:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46E56844AE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.176
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.176;
 helo=mail-qk1-f176.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46E56844AE
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:55 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-943e8d35f74so1345104685a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 22:13:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796278434; x=1796883234;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ygYTH2wMXJCFteNK2MDiELZLL3jXB3zxR0OsifalOWk=;
 b=ee8b910OC9B/DL1H0WCBsQRSnkJTCwoXRudkvz75qbnnwmirqXRRzy9FSQGUjXzhlk
 NU4iSMaS6+XcNa4trVfbdhJENLXH4KgVFrU4gP1kh+UmF/XvXLZu9iuzlnIFIYCMePPD
 bWBUSGC9elb0JxtuSRZmFHb3TEez4fRrZy00UzTNVLuGXCoHMmZpycfBCuSX7d2qya19
 9J4+j0S4TkoVnS8mGddSXDeIeE7N5pT82KDwvx2bogPfZHdkVLUGAr1jDoyFHFG+YLLC
 ObehLQIxDrXJdtXFSzuDHopmr4InE9nsm2Iai9LZud64peCb/8W68C/SIUDFrC8CXov/
 Texw==
X-Gm-Message-State: APuU4Z8rWLSwRZu5R94MNBsnrjjh56sGH2kvZxAGoY+VX5R59+41ihjQ
 73vxgVhfdRxikSCAm/e0UHDTm0RAcHgXZAft01KZTXuUtVMhAE9C2yMF
X-Gm-Gg: AZFdTZcKqmrkidTdzw3fybr4klNfReExz8uGmJjxRElHM9j/hD1BeTmV/J1rQtYiLdR
 cPE33DxDQw6211x/G2i+O5Pszy74SnBzABPY/qLGWHZYuFQOBW5GHP4RG4gP9Gi2n3/TaxbFb8o
 XI1NtjfI3YdDdsrZE7yMDa3LbVLLrtiRLQXO5zIi05r2vnRrne1K59I3pLy3FuVIfXbtf/GhzTi
 qGPVq87yihbDLfdjsGMpvGpfAsOVoZZu9RKG7WTedCxpiCa5weDfIc5ylaF5wyWz7o1lKPzdjQQ
 dlwIE8R8Cu2Pvcm/9kj5Yrq4e4OGgMcWXJkNQH3qBTIiswa2lSeLCZVewnCi1fzpWFSp1iPOCwd
 48TSMZbHfXZ5rBcCSovQghzVVQqxSE9XifI6xhunuzeevb1DtcT1+zh3we4cRjQhBBRbtm0eym5
 R0Y0cNTcjYQbHzPRme0E9nzf2xKp6qZs3nqRkeB9OUxMMuH/ofNEW2SZOQjcVfFauvuH7fAn0Xk
 RRYuFsTijLZuhKTHt3NleK3T1a0QGG8jgHfWujhvG2Tv/ssSqGxn0lHT1NHRLYakUJqqCzLvAm5
 UWxs72eh6YnbQjc8p/T0PYONTaJliR2emze2LVRJ7NfKROnnxAbQ5fXg7jSXhsh3BKynswdMTjd
 wHfeVGGDyP3EnYKxtEfVOnTT2Cj6fFN+6BjJ63YU4KW+MerQj4Y+N/T5BccowqTQ9kOox92GSIL
 i97QSk6TTywyYqiMtgo0mTYEqx
X-Received: by 2002:a05:620a:468d:b0:93e:d051:8f19 with SMTP id
 af79cd13be357-949ba9b3950mr7693112285a.40.1796278434028; 
 Wed, 02 Dec 2026 22:13:54 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:13:53 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 01:13:47 -0500
Subject: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
Boards put a PHY on that bus or wire the MAC straight to a switch port,
which the device tree describes on the PCI device's node with phy-mode
and a phy-handle or a fixed-link. An mdio child node describes the MAC's
MDIO bus. Document the node so those properties have a schema.

The existing falconfalls CE4100 tree lists the full PCI bus binding set
in compatible ("pci8086,2e6e.2", "pci8086,2e6e", "pciclass020000",
"pciclass0200"); only the vendor/device form is documented here, and its
IOAPIC interrupts do not fit the INTx pin pci-device.yaml allows either.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 92 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 93 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..afaab28e4292
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/intel,ce4100-gbe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel CE4100 family Gigabit Ethernet MAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Gigabit Ethernet MAC built into the Intel CE4100 family of media SoCs
+  (CE4100, CE4200, CE5300), a PCI function on the SoC's internal bus. It has
+  an RGMII interface, which can also run as RMII, and its own MDIO
+  controller. A board either puts a PHY on that MDIO bus or wires the MAC
+  straight to a switch port.
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: pci8086,2e6e
+
+  reg:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+      - rmii
+
+  managed: false
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  fixed-link: [ phy-mode ]
+  phy-handle: [ phy-mode ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            phy-mode = "rgmii-id";
+            phy-handle = <&phy1>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                phy1: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            /* MAC to MAC: the switch port adds the RGMII delays */
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..5573e4204746 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13424,6 +13424,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

