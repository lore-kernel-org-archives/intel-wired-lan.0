Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8557C606A686
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 00:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oHzMa+1u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 686004062E;
	Tue,  8 Dec 2026 00:23:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W5PaPDyiggMU; Tue,  8 Dec 2026 00:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8808F40641
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796689414;
	b=Y2VUxO3EmkvXVYOOhuC/hvQm/oct4vAVItzazYmULQkQwE6gr7W+ONpaXMeFD/reLfqA
	 StCyi1z3c+WPsP8mCmcQOWuTaTItLzNP2S1tEFoibpfCb9zkLpDF20yLNjsNf+uA6/uir
	 GlCqs8iW/R7c39lZk/5NHE0JJOxz87GTS5i2oBdTbFlWW/h+uJRigSW41hiCExg0zCRJ3
	 iPkcOlm98BhWp55he81RI9CEppjyRQiltqLok1GftI5Tl+7YCERYfSZF1LA88WbwTPZ7H
	 7FCONaLfUQlOQwEFlXahYIMUSOx3k/S7qAWHuKhyV0lMhWkcpj5fNZwJ5kmTOyUUi5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
	b=dNklzwu0D1vbeVxeHKxkzv/haaJ68kNfrX1WIWiGZW/ILFUuM8oY029TYEOvRxBGv7f+
	 xOdhvgz8/QOrz9FXxuyIE6b6l4BUvGjJ+GiY+BwNxJxHYB8ZDeGwPmz8nOCEFZDrSBDBH
	 ndlozxWtoyB3jZ1jSJc6PqLhRojLoBcZCmx+P6MXpAHhos2E2rm44JJe2tBb/6E8r1i7f
	 aIjT2cXpgQDqIMNwrvE8ZMOPb/P1nsa1m8n2aA5NGY+IwkfxYJBnvdT5Qs4hDjNY5vERM
	 qPfSHbLZJdfmD1Sof/HyaPhW5oDxomK1uVLoCsQoAXZO7/ec0uCx0W5ynmtAqc0m9fQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796689414;
	bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oHzMa+1uyLoqwpDGWEaEV0i/IBJ2Q5fP67Hxn6nS0jL3XY4GPSO5ADpZrr7MamzUe
	 9T5vJSd7eXZSfHDZYOitzPEmhHs7VHZdG4Fa9hZ7pRQaU6zMBPM6ZTBZxcjeTXChbo
	 S7YZwjr0p2yHnrV8Hd4L9hl0GvqmtvnznZkZPRT6aOK+cZOSz8OdAf6JBnEVZO3fFc
	 a8PBBadID0vWtJIBc9p7EnVeCSzFcQa+96W0Ld24/37lvlLrw/3OAoE+nDtiiF+Fa9
	 fy61dcpirjSNmFTCHtOIqreogtkCdn7uOWkBBN8jXPl5tDFJCLMOwelSiT8aW07DcS
	 Jdgfpxx7yAomw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8808F40641;
	Tue,  8 Dec 2026 00:23:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50AB01C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 41CBA60A5E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fYcVqMJSI8Ae for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 00:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0EFF66060E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.177;
 helo=mail-qk1-f177.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0EFF66060E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:31 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-9496317b730so453307385a.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 16:23:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796689410; x=1797294210;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MJjUiP1QJk6mO4CwfSsdi/aDmU3M9qepeiSvjnKKhBk=;
 b=uNkOD1/JEReZp2WZKqh3Rp/tjkC/Nnv21seczV00yAjyMMoQVDFMMMNUS4zBYvn5Gd
 qQdfq2EFMrYg16+0bUs/zFSymJZKR0lN51Q92lzGW5HhvebtWdZw6isA2TqGAOKjp9WX
 TUAHbBP6SmE/C+k5v2Xo505WTKQyg6w9g2LDy3bVjmk0lgdq+EmSMm2UmQDjhEp9hgMo
 XyaPjKt5srkjzkwZXT32ik09gqDzLWcCB1Qu4DvQVMXf9UP37lN2AgD7H25acywbv7J2
 ylJpKSUEEhKXf9h+umWOIJnnZON47VUSF1Z5ueOdejUng6OROI+wiIJOK7KFsBSgoSCW
 WLtQ==
X-Gm-Message-State: APuU4Z9avfcyd6lkaHg2OPhRVFu4ZlkBkSvVi8dhxgXmGVTW6ZR6qSiu
 XRut8v3HlSBphSjK1oWEgrQUXQKx+j/yKV8yfKG1pYXhwX5Lew/znsl6
X-Gm-Gg: AZFdTZfB1LgjbuS2Q151ojHvCgaSLwnkBwGTn/zb4XE05CfU8oOxhxy6BqKTcLQbTiE
 aB233BYdGugM0oWNfneTPZbWwHfyqVRG9FYOZ248L9bH2y6JRf/QePUeevhxi/WWiWg/X9fEpzt
 UKjA2g+y91DHV3q0ko6L00LXoA9h23ct+kbVVigztOnDKE6ptZSIYOBi2+yjddNDmu+oSQrlPQp
 G0dWlsqzeVeWz47aRpvUoADSJGIc9xLKrwgO2rO38DJGAIkwF/9QZJx2hfMRa04W/vhq59q61A/
 9+VCDJEbQBRrT7llW+zDUwFe9onDjX65LSahyA3WI+nYO6/mZmzFsgOTEiXJ+pzPa4adZb9yn2P
 dV0cZvpo5XbL8bi6q1k9nCapM/m1C+fSAQ3ro5F+bB/dqAiB7Hrzb2I6ZHiMafq8aUL1GsZ6dJW
 vjPmSOs/jplFPtD8fZ/OagvG/NZUyyfedZduI1ivylTNCQ2W4lCfulb1Z8xBTRcDbbfE9A78s+t
 ++x6OZr+872sVi8tPSTEC61xxPpR09ed6EosU++446yMzMOHDCTJH7dT4eccubEZYNfO3ZFlEBi
 JMhuG+vak3BWVi1lZGD608dDvrR2cfP7wPio3fwE6iHxK9JSvMOtrldUEP6E/GtnCQZH+adHmOM
 MCubeHf/C5q1Y7ngYds+PZPlb5OMw4oNaLUAWAQ5HfutDMKcF82YGQ7FFWQjlleQaIDY5LHnRpv
 RIzIAs2YgxcIFWAGbTAN3vojxE9VU+6F2DgRqF26pEFKzZ
X-Received: by 2002:a05:620a:7083:b0:936:ab1f:6aa4 with SMTP id
 af79cd13be357-94a826b7a0cmr1742888585a.1.1796689410490; 
 Mon, 07 Dec 2026 16:23:30 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:23:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:20 -0500
Subject: [PATCH iwl-next v3 1/4] dt-bindings: net: add the Intel CE4100 GbE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-e1000-phylink-v3-1-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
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
index bfa5a7248973..4bb2bfb1cf30 100644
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

