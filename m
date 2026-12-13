Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A6C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 07:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=GRlV3xp7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNK7kx8S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A6F460624;
	Sun, 13 Dec 2026 07:34:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y0129JY9JauW; Sun, 13 Dec 2026 07:34:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73D0460643
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797147265;
	b=VGcP6T6SezJvIKJJdrhu+F1YG4GZwrW9o0khMZG6FvWEKe9F7tK+U0wMp0OII47NG2iw
	 Z/DmsENLxZ3p6p2MFwzwgobBxou19gu4Zq8E1CqKTcp0DVw4W5lM3IHqcrKQkSCdhilx1
	 va7tymQQJMRqh17kKfjC15pr3h4H4OLpkpQH4bLVxfrltyk4O+o6hsjnl/8urR9o0yCZm
	 tAW5xgQwBk0tSG6xeLUF5faxl/m+g1wU9IMmgIbPIO9nXsIffb0cOoAHxXsA9NOjFHLwd
	 fl6bnpI1jOqQTukf0QfKYf+3+oODlNW+qO8joeTtsnM53mBaTv1LxoeNuvQRbFYjqGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797147265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JKZyGwWbXUl3AjBBJXpdIQGDA2Ci1A94LxAsBUt31z0=;
	b=fQHYKdmd1IUAKAMrAPKk4MWuBfohHqcNvvD4Rt6e/FZkjpTPNuGmnF5frV8FHLLvtQMf
	 GrxAKzJkvSUhj3T+YA7XUDOCGColF12asNeDEqWK4jRxecI2wbgyQlKIy6xNGoiJSvPvW
	 NB80u3xDaphSE8oIkDKCu/VM7QE0y1hfI2zECLemy4/oUQ6rbQW0Cj6urEvQwhjrKONUK
	 YAX575u7VUoFZyfGJS877lMe1HOs+5o+IbUrXOt4OMeMLBnyhWOw6lXhoBwzdiTAsjMjN
	 wEdCLF5CuHFj7/qOSGvI2XCvOSwvQ+Hc2LPiLlM+aYIHpz4OjhFvNWjQqzhJzhwWD8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797147265;
	bh=JKZyGwWbXUl3AjBBJXpdIQGDA2Ci1A94LxAsBUt31z0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=GRlV3xp7u6I05Rb1WJF2TxOy3b8Sak3alZUKiLOesrsXosbij6R4fXilQeQqXWI67
	 bL+KFOdcp7vX614T48rXHM03sQHHGjGB49BCjL/QUkfTdaM6I/R1lWWEvA36rDpG0b
	 C0sHLp7s4wRoOvO+SK9fIgGZ9UeU+T1kmGLaTlo1E2U2WOV3+Xkrg0e2vk2UJ8cogn
	 YLKBevpBRZYBMuRJEgw59ZD22EQxKwul+p6M1WJ0toDgmKddCqtTttgwis24bBFvcT
	 Oc5PM3u7arAPbmMCJ3eqLOGbjwCe28Ancs6jLiMg3OFDVTjieGWKURYWSbBYPrPkfo
	 ByLl2zl/iu+NQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73D0460643;
	Sun, 13 Dec 2026 07:34:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6B12364
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 07:34:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC70480F55
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 07:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qT82zMLpIX1V for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 07:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D812980F50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XNK7kx8S
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D812980F50
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 07:34:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D656B60093;
 Sun, 13 Dec 2026 07:34:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752ED1F00936;
 Sun, 13 Dec 2026 07:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797147260;
 bh=JKZyGwWbXUl3AjBBJXpdIQGDA2Ci1A94LxAsBUt31z0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XNK7kx8S8TtJEHjwkGrc0BtcJwk9gDPAxisGYlA1sfZ6RqeDQ96N4K1qihL50Dzx0
 RJYWY8GS5gz0RwpJmc4YCWJyNVr3sLKix5L5Fa+ZnFp1jSPgW0h1kksJakz2MhqK1f
 TeIrZtkdw8lOQ690vUpPjXcLz8xZF9TnmuzmEYPpQUm3a1lvp67hJdKvZC9q8USK12
 //0YJLxyqO/8b45faiRIsIb7y9Yqcb0rYQRTW26F2glRalgArJPb4DjcuH9BeqwETR
 Tt6s2CL8HlJgGKVX6rio4wSVblpcpm+A+yVshaQfWJlx9LgRgCviEYkRuh32BVUcQN
 3U4OhvqR3auNw==
Message-ID: <sashiko-outbox-266389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 07:34:20 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i40e: 1000BASE_T_OPTICAL change unmasks 1000baseT_Full on
  optical fiber links
--

commit 86555ac52650a38f7d3ec7f92b52c0da862af461
Author: Alex Guo <alexguo1023@gmail.com>

i40e: report 1000BASE_T_OPTICAL PHYs as 1000baseT copper ports

This commit maps I40E_PHY_TYPE_1000BASE_T_OPTICAL to I40E_MEDIA_TYPE_BASET
in i40e_get_media_type() and moves I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL
from 1000baseX_Full to 1000baseT_Full in i40e_phy_type_to_ethtool().

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net=
/ethernet/intel/i40e/i40e_ethtool.c
> index 58d842d676422..213f44239c91f 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> @@ -564,7 +564,8 @@ static void i40e_phy_type_to_ethtool(struct i40e_pf *=
pf,
>  			ethtool_link_ksettings_add_link_mode(ks, advertising,
>  							     100baseT_Full);
>  	}
> -	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T) {
> +	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T ||
> +	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL) {
>  		ethtool_link_ksettings_add_link_mode(ks, supported,
>  						     1000baseT_Full);
>  		if (hw_link_info->requested_speeds & I40E_LINK_SPEED_1GB)

[Severity: Low]
Can this unmask 1000baseT_Full on optical 1000BASE-SX/LX fiber links?

On X722 and pre-API-1.7 XL710 SFP+ ports, i40e_aq_get_link_info() does not
overwrite hw->phy.phy_types with the per-module link_type, so phy_types
retains the full NVM capability mask including
I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL when an optical module is linked up.

In i40e_get_settings_link_up(), the optical fiber switch arm still has a
legacy block that adds 1000baseT_Full for SX/LX modules:

drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_get_settings_link_up() {
	...
		if (hw_link_info->module_type[2] &
		    I40E_MODULE_TYPE_1000BASE_SX ||
		    hw_link_info->module_type[2] &
		    I40E_MODULE_TYPE_1000BASE_LX) {
			ethtool_link_ksettings_add_link_mode(ks, supported,
							     1000baseT_Full);
			if (hw_link_info->requested_speeds &
			    I40E_LINK_SPEED_1GB)
				ethtool_link_ksettings_add_link_mode(
				     ks, advertising, 1000baseT_Full);
		}
	...
}

Previously ethtool_intersect_link_masks() stripped 1000baseT_Full because
cap_ksettings lacked it.  With this change, a PORT_FIBRE link with a
1000BASE-SX/LX module spuriously reports 1000baseT/Full alongside
1000baseX/Full in supported and advertised link modes.

Removing that obsolete 1000baseT_Full block in i40e_get_settings_link_up()
would prevent this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179706084372.254108=
2.1987419293392896213@gmail.com?part=3D1
