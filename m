Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD93D606A334
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EDdiPYso;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUClankN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE127408DE;
	Wed,  2 Dec 2026 07:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6_s3daFkNOt5; Wed,  2 Dec 2026 07:21:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3B97408E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796196114;
	b=Bk26Dw4SKxaEXZaCyGbogMW7qqkJfI3+cd85RB/JedV+foYtd/PEyUYMZX4j5O5XBVbH
	 CKWMu5ZZUuuFY7puuRVUmTRMuv+9Za4vzWjbwBt+JA0TYtpSKMyuVdmDMM2ioDSq2QUHH
	 1MKNCYgKnx0Q7AlsdhAe7LmiCXXrAtG5Jxs82dCGOLzE1YgAQwAWInUGUvzgdwpSicWQD
	 JrJd7Pp7hgU7rVgLEt89ob5Eotn83ITUjHXMDQt8rYEWCG2yyJ9NEFC5iGzrQILZcOlcC
	 2qUD7mXZZycspjSaNYWs9yt/0LMZrPNcEbe0d0zbsizmr2NmG++vKCPavC0OWoLonKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796196114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jaR1ylNdSv9M5N9yhsBDgYFJnhAHEPDidyafrkB4ses=;
	b=DWp9x2LsB76Et1pVru5As1mDtehiYZ9I8C5Gdt3phf0wakXiTuP0uhjMhu9WXY0KUgy2
	 PoRDxX5s25aMsXdNHnMw3shSYEoiPAB/AEdhsDd/uclnQgzqQt/r/2qK8hnKVXmjdH3a8
	 OZH0xbord/2/NJOuPO0BDB9HoKESjb9Uh78ZfrE20N679jRgS5SyOLV3OU5zOguQt8cDP
	 05ej7IhUgoL/hBbQfSv2M1H19eC4gq6U384CRRSq/jfoudt/9bdcmd6VrKGlUiE8pEJun
	 J0rlixKaIkP+hOysflWIitAVOt55vrgzENsrYfhgJGHcywiYU01lLXN6bt43C64Ffug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUClankN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796196114;
	bh=jaR1ylNdSv9M5N9yhsBDgYFJnhAHEPDidyafrkB4ses=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=EDdiPYsoPQWFOti9heBgeoulg9mhEOYECX9JwmzCg3Zy5SANWTjwSLXTFSl0TbzZI
	 5/NiKYa2pB3kRaD98yT51/fUJ9gNLkp7lR9UVeUevahx/8Qg0L/5XsQzX1FLhgadmh
	 Uld9e9yca5Qb9oSolG6ksxtLtvjkw433qlOwiScpaGcslQTq8pdtK/1HBuoErm14wK
	 zB5JYbZ96VbaixTP8TzI3N/osGSi2Eyd98sGVQHZSTmoVnXpN4NdDjht3lZQyK245f
	 tvXuMwj50o0slZSXVIvxMc8eHNwe83+hYeQBPwGUP/oS6cebcn6K9n68aGATOa8jTp
	 jEE0Rm3feUnNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3B97408E0;
	Wed,  2 Dec 2026 07:21:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AA06427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:21:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7F053408DB
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:21:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jG08Nk-vjaZz for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:21:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E92F404A1
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kUClankN
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8E92F404A1
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:21:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 554F040D40;
 Wed,  2 Dec 2026 07:21:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0849B1F000C1;
 Wed,  2 Dec 2026 07:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796196111;
 bh=jaR1ylNdSv9M5N9yhsBDgYFJnhAHEPDidyafrkB4ses=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kUClankNE5AJmGk/Gkxyjra8Kv7A7jgJTMcJhLiyHJzyBmDz3+KV6+12MZO6BWNvz
 46OBX1rguC6b0MkseThSOav7r/ztEISuDpyCBzIB6HQVk16jO6eDEG8AAju8bBdW+G
 4iJg7T4AVszXUkNH9F2lIN1UrGRvz2OaD6ePQ4wwvHe9Hl27Q8hX46PoKxYBR7MtbQ
 7lNn5WNmcWEphuHhennhR3BRSjyFijeD4F/Qe96WVqQYVtSOWbYIHWNPXCOValiyf/
 d/ceWxDBJRT1BIqg3v2vHhI+Va9tTO/IpcgCWmEERZbBxz9A6RldX1V4NqXpFQxdjW
 K71AIJIUJWlew==
Message-ID: <sashiko-outbox-245053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:21:50 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: intel,ce4100-gbe: missing rmii in phy-mode
  enum
- [Low] dt-bindings: net: intel,ce4100-gbe: overly restrictive mdio
  dependencies
--

commit 1c33a2ff8d643479894578bf432560e0535edc2b
Author: Joseph Telaak <joseph@telaak.dev>

dt-bindings: net: add the Intel CE4100 GbE

This commit adds a Device Tree binding schema for the Intel CE4100 family
Gigabit Ethernet PCI function (pci8086,2e6e).

> diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml =
b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
> new file mode 100644
> index 0000000000000..98b56e9bb516f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
> @@ -0,0 +1,90 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: pci8086,2e6e
> +
> +  reg:
> +    maxItems: 1
> +
> +  phy-mode:
> +    enum:
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid

[Severity: Low]
Should phy-mode also allow rmii?

The CE4100 MAC supports switching between RGMII and RMII via the
CE4100-specific E1000_CTL_AUX register, and the e1000 driver configures
E1000_CTL_AUX_RMII for the RTL8201N RMII PHY on CE4100 in
gbe_dhg_phy_setup():

drivers/net/ethernet/intel/e1000/e1000_hw.c:gbe_dhg_phy_setup() {
	...
	case e1000_phy_8201:
		/* Set RMII mode */
		ctrl_aux =3D er32(CTL_AUX);
		ctrl_aux |=3D E1000_CTL_AUX_RMII;
		ew32(CTL_AUX, ctrl_aux);
	...
}

Omitting rmii from the enum will cause dtbs_check failures on CE4100 boards
wired to an RMII PHY.

> +
> +  managed: false
> +
> +  mdio:
> +    $ref: mdio.yaml#
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +
> +dependencies:
> +  fixed-link: [ phy-mode ]
> +  phy-handle: [ phy-mode, mdio ]
> +  mdio: [ phy-handle ]

[Severity: Low]
Are the mutual dependencies between phy-handle and mdio too restrictive for
valid board topologies?

Requiring phy-handle and mdio to always appear together rejects boards where
the MAC uses fixed-link to a switch port while the switch itself sits on the
MAC's MDIO bus, or where phy-handle references a PHY on a separate MDIO
controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-e1000-phyl=
ink-v1-0-21e6f1c816a0@telaak.dev?part=3D1
