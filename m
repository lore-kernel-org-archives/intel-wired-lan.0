Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5F9606A68A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UVt4ZCXY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58B07608B9;
	Tue,  1 Dec 2026 07:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W-B-PoZOwJxY; Tue,  1 Dec 2026 07:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89E84608B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796109691;
	b=l1RF9Hf0WyL8LtNq2jHZpv+SKD8PboGW0q4lxP4L3idGdfAI8YWy449XCnZE02X35MPV
	 Nk0PMD+Y9l/O2bJzE2lNUU+FOAEnqjPbnkrU1u7tONyGd4jeDDDH/fWmBLALidLxfESOM
	 ukGTkmPJzBVxJErdnvVZl7/+zpH8EdUxNpPAv9QLpmHGlUhAzebttPQ1kN4An3ri7uZfc
	 j+sKQLWskOMAQly/29IpRw6VLXngYI/A8FWxw8H3RPr/ib9BXyzoCV3EogCTiYslpPUrC
	 eZSuE+gaExu+d38mYCiqwxPx4hQdyDei6aSNicR9VoqJHQEZpHVnjm25H4ubOyvTEtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
	b=L8CHdXCn6yDe9VWUtmKs9d9Q/jW6ZgZOy7R0s2x1gqai0khTHA/ov0yfYPNB28AyzfKK
	 m2CSDix7bmTnj/UExDp5QuWg3i7hKrKeNlRAv9xcGq7UCrlr0KAJYRN5nNigXkHRa91B8
	 nfNALTa5RMBmVIvL9nvrHpWpwg0RRsaVNW/Y79WO6SvhRt16ZHqpEA3h02vPdnAB+Y0et
	 BzPmHuExKrWFkrwVT6B+zgKNkbaq56qCMxGfaAGq+gx1RQ+YxmLaRr3ysLCS+lTNURqSw
	 aCieTA7LpkOYFuZZ2nT0N7x1x8HJQf3UaxYIIpG6n1VVvAW/XdAU/VvGz8geZR+Rg/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796109691;
	bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UVt4ZCXYYAAdV6vddM0qXulGAsRKK7pmdz8SMaNXyetBxbuJ7/E5fY2Ah0dKd8Fl4
	 7X9aXrH8UhqawLCzAgrvNi3RB6+bUfemy41lCzspy8lAPAWsZ2jxDNoum9qdLIPgO9
	 2mFrdK3zwNm/3M4TLNNNgiDJQKZd5ukbri5d8NnzNZHIh5Ey+OLfwkeYi9yphdRSdg
	 y7o4sYQyZI/nkMJwEbrtye1csKLzUDax1SvDzUka8wUwPHZ7EiDpi/zHbZ4yYqHisJ
	 K0OrLdp5dWDN2CvuLOf85aoyKV3L+aXWIpefkMVw8nGhbA5fsfEQpzqWOtphlt2uny
	 aRcIGoCx8puzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89E84608B3;
	Tue,  1 Dec 2026 07:21:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F9FB325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 80DB980A87
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id juCqFgMOQUP6 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7EE1C80A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.172;
 helo=mail-yw1-f172.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7EE1C80A5A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:28 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b4d543b6b6so68162077b3.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 23:21:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796109687; x=1796714487;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pmtwH+Tj4EnPT8I69f9BNYADFkI07tF35q4ExoKhLBU=;
 b=UbT73RnXMs7zGF9SHulr8vdr+IKhTjmjRw3XphthQB/tw2IPDL5QoIq6DfE/ZCfuey
 6tGjalQdmg/sPk9ROdQBLdc7YdRZMRZnPLn3Gee1CEe1fzpSEwIGxxKaEXfjsMC1qthL
 ULDibO9xPVqCMNTlO6TbPjpsgMaYjecvsZpRUo2rqDQ9sLfIIQTDqb7r/CrBFVgsUEvK
 7cczEE/NJdzcWj6DeRbMrlWGvyUxVP+a+LKZc418XceH8rx3skAlJNxjDQ4EYc5IdD3N
 bQEQUgEmJzC1bPryfM4U3wSp63Is2iktxXKWFCGa5OMs46+TFnp4De2yoRq1tuNXJcCi
 lDyA==
X-Gm-Message-State: APuU4Z+fHbS9v2Vp2pn9BNzBNwAsHZwBpmM74FB4GTMxAL1zuOSg+nTW
 rYdWa3F2kz8/XwiiwgwvOpahnjbxhI9xoG4bAVUmoRr05J933sehQBro
X-Gm-Gg: AZFdTZdkgWqP4VrneOoOVHneVP+F1lVK1JVLwmGKK2cqZ+pJ0b2u9ApsU3FtJ3y311j
 JAnSqUo2i2ypOahYWlkLVqwZfY5crUVuBOaD141/qd7JJyYabyTf98DIB9s0jJvhi3+gRgjXz+g
 r65/jsLteR+8kb74XvdxtHnnSdEKBmV0RRM9Hp43KJYhm1TURO2PAABVQ+2Pt57Cvm/NJNIcnRl
 D7WIB/0ntmiL/MvJZAq+0H7CTLAFbzix1yNEnvB0Mao8yg0aey+iCi2uANlwDa8ITjQr132S331
 zsxSH+fgbvts1/DRswOiOO21itn4fSWC/EmUKCszwn2uxZLpA423RxEcvE1HB/hv5kw295beon+
 VxIHwXOftHABQxddlzQ8tqsnBYZpY8DZF7O3njtFCL+o36O2/J7zoG0uMlwef0DkV6CkvQs3HTL
 BJsyzWdDjeCxU2hBfq7MPENe8vhoNiTCKkyYFooF7LX//Pdk+t14L7zkCDOu4AN/wj4hwZoO9PB
 VJ+efWn699ZBldbXpRzcH845KYRpG6/aJkxHOdKtilZLa43tm/IG5Jy3YyVrGA4QyUxcgM27Ofj
 HT4i1Wwv5njxenekTWmiSaNxOc/AEMPLdLX8asmFYTxCI2//wj84Ulk2Xo3UB8AdNt+qRK/ekA3
 LP6ifHbdoX/s1IIEl4EC5IhyJoTWnpZZhEKZ/BJ9C1vfG231e5Cy93sW5BvCDtUZqLcXC16STxY
 45L4BuMn7q0j4UuH8N/L0cpT6ZAuNrNv0Dao7hE5Hp8V9J
X-Received: by 2002:a05:690c:b9a:b0:8b3:398e:7fe5 with SMTP id
 00721157ae682-8b52045f900mr122789417b3.39.1796109687040; 
 Mon, 30 Nov 2026 23:21:27 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:21:24 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 01 Dec 2026 02:21:17 -0500
Subject: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
In-Reply-To: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
interface and its own MDIO controller. Boards put a PHY on that bus or
wire the MAC straight to a switch port, which the device tree describes
on the PCI device's node with phy-mode and a phy-handle with an mdio
node, or a fixed-link. Document the node so those properties have a
schema.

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
index 000000000000..98b56e9bb516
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
+  an RGMII interface and its own MDIO controller. A board either puts a PHY
+  on that MDIO bus or wires the MAC straight to a switch port.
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
+  phy-handle: [ phy-mode, mdio ]
+  mdio: [ phy-handle ]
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

