Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B9606A6B2
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UO8c56BJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 67F2C80D47;
	Fri, 11 Dec 2026 01:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Tm94SagHKXE; Fri, 11 Dec 2026 01:07:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89CF180D59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796951277;
	b=gAQAlDDw8JB86UEA9P5C/CNX0pdWH/fygRSaxzwuIkP2soojthMAqnQNP9Nyr/UR3tNm
	 qQs+jHDHoacrnVL72NRZh/fg04fCa/pLBIenIXepX8kj/bgS4lW6hnSWxvbv5H5e0TFYd
	 SkewQfCGA4ZtmYUQipiqnmYG7BUzvi57hqV8sT2RPfqzsWj1Und5L+hCIPWmE2/kmEnpQ
	 hgsXnxLfkHzwQZGcaXNBGeoqyTxdwgt0QBDgkPIc6coGRYhyisxgplAFxMR0d6XslYdoP
	 tL53nqhPwRazKftFAbhVkjAXzG6qU8+O4SrZp8ncqvwC+FQ/stT+fzVHKNJklPT3n/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796951277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
	b=psAJy65SC30HLiRm7bXAAbWaAYA76cQKWuwSryJDZ3dn3AzjHOXL/YwAAAKe8U2e6GKV
	 T5rc8I6TVrtRLrcRWvpvckCV2Umea/XzQlbPPrDZd1QGiaxYhhj1iQp8+ltUpLN9su4bD
	 oBm5ZO330ymrQbJL3UXYVnaKM6lk5RQuOzvyVvzdxt6qEmzJwZHNjSBYoFNd7v2RdOJ+Y
	 890EzgK2wbxSXs+ywItfku2fOWf0bNo3uTo3oSn+VdVlW36AjcpLit02ww5S9lIj1963i
	 IcP731UBiNU+gZXCSH8///3kWzOnBwBiw2iqykCoUufQD4IPtxswJ4Rg633SfpYS5Lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796951277;
	bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UO8c56BJJUPGA9KSvUgTYnZc4+C/oTxGnTVPAeoosFyjvQyrgtEpsq2V68Y6sI6Mu
	 2fC67469SyoNDK/5zJSAxAhWi4IpNcCVRD30K8L91m1DHZQ7U0u2PAC1aKOpujvhV7
	 55l//jBZIhpQp8mX7TlAStqC9ph1HLUM/AdAznEEnNdg/eWog/0GIZ1vxc/u4yMGJ2
	 J/bWmONXd/ThMfnkvLE5CoHLcvbjTr63+YxXvsySPcOM7G19S1eRZL2bh1Wk/gD0PU
	 /Qp4s6ocBZc+VO0c8asabSKL2rO9wxRpSs5gEhQ0LoX5DfNZ/qxWnsraKjZVYPOGX7
	 HBBF4np3nIMIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89CF180D59;
	Fri, 11 Dec 2026 01:07:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE825D3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4DF940149
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pKPkfFCcOyW4 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 898D640074
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.172;
 helo=mail-yw1-f172.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 898D640074
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:54 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so1835047b3.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:07:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796951273; x=1797556073;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
 b=QcVyAQbV8GcgI5JsVArxdoOBvCRAiKo5ThnnlmOfWxIUKUL0g2y4S3GxDFhnWatYwM
 ZzIQpmbHJnQV07cdqLU90UvxPSzzPU9HVx2sWqKRdVtakgdGKzxweuG/xv6ezb6cJGgb
 CmFP7ApOdQpq04E9aYf60Bpe7C3aeVVxbc5sQbrvpL6N4Ih5k3uXmmMU9wRZIxwX34Dx
 2MzZYMKo7SvCU0EFz3Andq7CL2n8F8qiTCU6384Qtv5XBCrVd1kxhFduuXWOmpkK3M/S
 tZtOAUxfBljNsKlqnIvRc3YqMdZWpnnhXdRlC8ZBrU/f0YLBSZpHhLxRSFgfc9Y4P5Zk
 OYyA==
X-Gm-Message-State: APuU4Z/pFKhnfb1wn8FTNxNpGE685B0kMnMlLowVunL5stehS3Dn3KZm
 Mt4zO133wZmRS0daZRRwcg9r0J7owlQk5WXm0xfixuyZ04XhxsByXUOF
X-Gm-Gg: AZFdTZePvyJLhi1Xllt8WalyzGmKlqtQLhlnEAMjuAptGkvfZ1L6gj+5VOnrVxsZ2TS
 +/piTrcOmD1pQ+8pLmmbs/kDFoU2T68SpODXN2QPa8v5l0hvlY7nnzsgLDrNpKp+TVHDy5rOVOZ
 hCVFiuAX/JMeZQs1rCjeYxkgE6pIEmH3Hl6CRec/NEhkpEJjGPBr3MQaY+gUZtjrXPkVvKGlozQ
 PNGV2FpFXJoVs82fFBC04AN1+jXuUP3a8hfwdn8QEJ2Mujn3P7vZFP1fqqrhD90fnZrkA5aKoXQ
 vE2Pb+FlF+3+r55BEYf/oLLvv9an67x9kbT9fsAuD2svcrXg0PIq/9Ai5+TkZQ8jt9UFNXVUdXi
 CKAMO+hNULnnch9eAvpIbR6QCdWpvUNwYkg6iNyEXBrF2sL5L9vxpeDRt7GGaESbeXoHjQODWE8
 +dvVqrDxCceGihzmTlhR78b3x98tIN9ervnSO0KEHIRvIKP3Gd/GYo0Do7/mNF/5fNpzjI6KwZY
 t+XPpqFKOWG7N6ZY0LiuH7JH/zpf/aT7IRE3qUg368uh+DZDlYnyXz+88nfNFKl4csBNGmrjZSP
 T/utBQQp5P75ER99M1URg+Hh7k3uoWn7ZssVmz3cszNQ4cli5XjlwwtVCosVVcgotVEwfCAelN5
 vriGIeUUm1RW3/rWlY1/1XipppCV7f/EaXqsPucqo0mZz0LQGodXnpycXDCCVZcMq282xYyZPOf
 Cn6AuDx1kv2Fr41cW1sIPMhgAC
X-Received: by 2002:a05:690c:7103:b0:8b7:5558:1aa5 with SMTP id
 00721157ae682-8b7626ad3e0mr494787b3.17.1796951272989; 
 Thu, 10 Dec 2026 17:07:52 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:07:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:47 -0500
Subject: [PATCH iwl-next v4 1/4] dt-bindings: net: add the Intel CE4100 GbE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-e1000-phylink-v4-1-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..d7a7a4d0f8d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,90 @@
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
index 70be821a1bb3..a4994ccd072a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13425,6 +13425,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

