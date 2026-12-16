Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85681606A696
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 07:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7PKv0V3V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5922D60B0F;
	Wed, 16 Dec 2026 07:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G7BrOSc91wil; Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B289060AFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797405751;
	b=oiFPgFYWZusBu3ORkQ7ZgZ8onxcNydvSde42R25nTp/TPnF+k4GwJcq1gjIvLqjBMYOH
	 oyN1YUjZEIk0jlYAooQ8h3m32AXScYntsxEaZIEJKmZhsSvYV+M15wb/kUxw0lgFR6cdG
	 1YhMSRe0OwB4Rc80AWTslonbZyHvPRUV2HNR9JNVgMB2l5SvOsObXGEtLNsxmWS8XsEky
	 4P9SN8+URQnx3Zy2lAcTPLxxAXQ7fOrnfyWkoz+RZedEKuiWlIHcTGAwHo57GSCegvxnJ
	 XwN+/mlB7NV9+2SyhmzyxJNlMewi/MwWjwMJBFKliVljE31DHK4CHorpBBpRkGdMXKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405751;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
	b=j98SjXWaixd/nmzY31wEO8FDh1128+BjKxzD3hANo1PZW2v4MamiEZkoXRp+oMMXsYA2
	 Ofqzw0F2Iuq8M8P76NpcterlQVu9iDH0D10hlNjhE9QSYLdCJk3l1dPbg6nvB5wkTl7DT
	 mL0ncUSdjQa3QynGyYeby5SmIHPjhz6YmskKXr1pXZK6dX1wxeo9eHRHd/w9ArSS74g3X
	 +KWLcShQS25IuIxNCQ8iiQB84URCZAEnrHlzX40lFYWbO230xGKCqPsew3Yctv1dxmK3v
	 tVOESzN7Hw8fCxQTA7M3ljIu9/ztQjrr2iYF6RIRpw7/H47kW7psSVc1U/H0SVYi60Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797405751;
	bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7PKv0V3V8VytQYN8rCxHO11Z1Z7q4jPklKMAybfGSGEEx9w9ZVPAiAyoFIMNTR1tl
	 VKCqTTpKXIs0W+S/EJfTrwoOT1STwPh42R7G+6Mgrq83ll2ys+sFbx7B4IVvvPIEoN
	 7nIrPbOKWcm6ExhqhnstFQiLUS2L8hnI9Q8EzG25fJQjGmpVswZ3Q5g0yjS8TtW/so
	 GvtmSkhQ/Lk1WAB2WGFEuEbOLRr9mZf6tnxoZjY1waktbEE0vrDXXa1NL4sSCiqOoR
	 cNO/zPOOZr0UES5f17Y7DzUB4IaAUIggCKhMp+ddZUbqBozlTs/unWrx8BCEossi5k
	 5RblKpwOVTk9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B289060AFB;
	Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B9BEBD7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F11940E99
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dUnrI_WmJOP9 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 07:22:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 625E440E94
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=209.85.160.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.160.173;
 helo=mail-qt1-f173.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 625E440E94
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:27 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-53664b4860bso15874371cf.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:22:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797405747; x=1798010547;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
 b=EIzabVT5bxthNXkNuBfTWqO+j0HLotZu6RhQVjy7GslE16o5ne61qsztspDK6J74/U
 YJlloAd4e+tKVRlJ7myuh7TrkXoEhP/IxxO+LpJ7SUh/VeNKLjKeWCyukvtCosOB+VWS
 BAK1Z8dAqPl3eKo8cLS1aToK4yWCNU0rbMfurvv52u9P5zHLqTOBLh7FspnlNiqq0ZNd
 rn+3QT0fP9bM4wlpufISJWWaq8zXcnCpP0AUR8gv028/Wvr/kTCguDnd4chq9HwWMZb+
 GcUS5WZ50VdcdAt6vUVmK0Jh6ForeQHDwiG5L90JxZz2R8rif0KvAM76t5gJ6CODeEPV
 heDw==
X-Gm-Message-State: AB4q+uHU0zdsaUYZPSsF5SgGNTi1KtWdhCUBzv/IkknY2cwEscmemZVt
 oCGIbYZ1EiOsUZX7RGcCPwkfxEta+CbPIu7F/181nuvDIVB6Eb1kWQ4f
X-Gm-Gg: AZFdTZeNhonu30YL6NiqccGMaE0jy3iHDp4bsmgGd+1+Ya0WPA6WXkFIwoMLLxjuFT8
 BKaDIvDmuWllhNe6iYCjcl1yaLCAeWBuHRCsCyCKcH1l9k9NGV5MWcKulHCpPTg60HHuRojxcfw
 PlpwZvh/78H2O0BrXAO54Uo8oltVLkHHznLL9KnMcZCrrjME4C6Z4U94oFx0Qewbk3UhGiVpzNr
 xqMAZETvjAJV7CJMPm4kUE4F2BAzgABHk67SoSbQFXjiPwg7ojQJHkECdtKxNAhcCT16ulsMvkq
 82QkVgl45Vgv/GYM1JStXJYz8fAMoxPOYfxrBQLTq0a3NXifPXeMnd/ChMV0Clc6/mJxn1WfddD
 Fdq+2eqnKUh2Uq6PAATl9DmBQvnI3ySYzzwl0rXjc5tdWT5Cz1v9M+/tiOWJdciYzP4Gfi158I0
 fVn9ThDrxLQZQRfHeXOEX5aNEMEnGF9srY6nP06a3SUlP7fZc5vBSSzrkGSYV1biZf7rVirIMqi
 ACVDN9Rk4ZI0qKRilsj1+2HlLovfggO+S6JhNnHqBJMgsEkqbyk5KDwfNPSBLaRqqsUxOPccA0g
 qowCsTJ7eB1fvd72cJnTmYKT2/ByiEAMfhxByXwzFuZV+7uaI7OZs3zAYrcWGH0RDD4w4muGW/T
 EdqnE66lNz7rMiulZCv7z2pulF/eOljjH7Lg6LsZ7nE4rBpCP0rPi6mG97/PUFUcQ0KZJWlxuw7
 /jBSEut+xGFMSPZ5mXRoA0/SY/V9kaTHiUgueBIL6VwqX01g==
X-Received: by 2002:a05:622a:2292:b0:55d:846f:ca79 with SMTP id
 d75a77b69052e-5604000883dmr20044731cf.55.1797405746781; 
 Tue, 15 Dec 2026 23:22:26 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:21 -0500
Subject: [PATCH iwl-next v5 1/4] dt-bindings: net: add the Intel CE4100 GbE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-e1000-phylink-v5-1-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 0000000000000..d7a7a4d0f8d0a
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
index 0675dbf094ac6..30b6f4dd2f2a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13427,6 +13427,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

