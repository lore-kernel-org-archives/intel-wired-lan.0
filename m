Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AEE606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=B3VZB2cn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpQbmiXz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 009D440ACB;
	Fri, 11 Dec 2026 10:16:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GmPd8Yw57ASQ; Fri, 11 Dec 2026 10:16:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E1C640AD1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796984207;
	b=sgTimh3Cm/Tc4jFmM1VLW1DFRV8rZsmVKu1jRwklwNNaBUp204o+XdrrcImsnPRSeih7
	 wPTSUvt+mH/CYSbJNvvZSSRMQ2kvDXRfY1myaQSo1vvAnFssRHcdyjTkQPG0Lp6KA4QrC
	 p1/axzDnlrcrbr6iJo7ISklLp628uomSmX6SOO+IARJ1rtoGpMnrK62niPdqdbY5V7+qR
	 XtNsFs1QTE1qeu78rzfrsiYu+iJ8/BVUSOJMJ8EA7FiId7xLvB3pDtZkINMxYXDCbYcgK
	 1KMSkXjiuen/+/dwirsB4UgSFhIxuEPjxY0vBaF7oR5B7ehWKweoJGvdavTpiVSV8ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796984207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=31emRAmVG1CWvDP90h07xN2C7/wr52kth3H3Evct2Ow=;
	b=ch7+UpBbiLTGGCrDty0BJqNFNGC0oi4fH30LHBwU1CILiNVCU2iWsc9BxJw562xrp8nP
	 /1nDvEJDDsJz15OXO6YMMCXeARavER2+MPXp6UPNrcN0Y65QleMZuKhjfTyJU7S80GSns
	 OK/lbV6hK2e2kJABw5ikF5IVsvC5+mmyPnNRoX9RGc3vOSfpZu+YfHrrh1qScCObEnk9X
	 kGc2yoCj7tH2LvZ3VtIY85t7tytOMCNjqsyszAv+n8cYMjKmtRTHdXXoUK/JZhJtWo771
	 oOyqv41nsPy3vfBoMjjvY0SH6SzX+g/ZO7u8B9S28uDDpnqFHimiiv1vL77JAbJ/oEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796984207;
	bh=31emRAmVG1CWvDP90h07xN2C7/wr52kth3H3Evct2Ow=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=B3VZB2cnXgNbtvHQo5rw2PmFw/lfbAAdhdDiWTsZxXAud029oLO7lk0c4P20KVQbv
	 JGLwZYokdQXkpZu+0FFHmk/TcldRJm6R6PRe/ZUsmzygyjtuDXK+YBOd6mFwP9qu5z
	 I7AeKI2hpbbkZmAjGy/R0dn2GmjAXgTm4NRJPFFbk9xeMge1O3vkkYIuOZCFyVpq7u
	 URlN3WoWEq/tEan3rP/t6Ae1lxF4CpXhdWMZCRYrkAsuNBU6z1fSqAMEiXXpPK5Sxj
	 Ro/ip/1EQ0bk6to6CaqqUYT/nI66PX+VP/fNkNkxPinjI28FWwQJVGtSkfEXohAAjr
	 iei6UJu6bLJ2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E1C640AD1;
	Fri, 11 Dec 2026 10:16:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B85EB325
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 10:16:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9E6AC60627
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 10:16:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jz5qQp36jBpX for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 10:16:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E479605F3
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SpQbmiXz
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E479605F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 10:16:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A1E9612A8;
 Fri, 11 Dec 2026 10:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09C81F0092B;
 Fri, 11 Dec 2026 10:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796984202;
 bh=31emRAmVG1CWvDP90h07xN2C7/wr52kth3H3Evct2Ow=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SpQbmiXzxd9WisSlUQzJom25rYfnkW6WpM6syE50cFYCeOehEo/zpD2OHLjJbbeCk
 reLLGQC2aaMD+LiZDLD0+vBZcY051f+FWNQ7wP42fZ0/HGx43HqJqpRtUmAm/VtMuH
 KG/PvmYxgXI+DHMdVEnENqMEbP2zYp0bKSuO0pbD+IpfF5WIJDzmJYrzirifmT9V6K
 3lm5LV1/jMGzt1hhiU/mRf9rcSD/tdpSN76cpRtLleOGzi51xnDsity+qL1M1M55yv
 chXS7mOwI8W2HYC6NgJdF+yr2xyeAUPe2YoAznYaUQ4KVAeRyCCPgJya85QWXr0JrI
 znOamTbugsz+Q==
Message-ID: <sashiko-outbox-263069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
To: "Karen Ostrowska" <karen.ostrowska@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261210101501.1314320-1-karen.ostrowska@intel.com>
References: <20261210101501.1314320-1-karen.ostrowska@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:16:41 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: VF AQ LLDP rule leaks on release or FW LLDP enable after
  failed delete
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] ice: null pointer dereference in ice_vf_update_mac_lldp_num()
  [1]
--

commit 029afdd3c6e7f708b3ca4b25abcfab4bcc23fb01
Author: Karen Ostrowska <karen.ostrowska@intel.com>

ice: restore AQ-based Rx LLDP rule after reset

This commit tracks AQ-based Rx LLDP rules per VSI using a new
ICE_VSI_RX_LLDP_AQ state bit, restores the rule on the PF VSI after a
reset, and clears or removes it on VF resets and devlink reinit.

> diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/et=
hernet/intel/ice/ice_vf_lib.c
> index b91eec0adf51a..2be3a38d89fb6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
> @@ -268,6 +268,10 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
> =20
>  	vsi->flags =3D ICE_VSI_FLAG_NO_INIT;
> =20
> +	/* The HW VSI is kept, and with it the AQ-based Rx LLDP rule */
> +	if (test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state))
> +		ice_vsi_cfg_sw_lldp(vsi, false, false);
> +
>  	ice_vsi_decfg(vsi);
>  	ice_fltr_remove_all(vsi);

[Severity: Medium]
Can a failed AQ delete here leave the VF's AQ-based Rx LLDP rule leaked
in firmware?

Before ice_vf_reconfig_vsi() runs, ice_vf_pre_vsi_rebuild() calls
ice_vf_clear_counters(), which zeroes vf->num_mac_lldp.  If
ice_vsi_cfg_sw_lldp(vsi, false, false) fails transiently,
ICE_VSI_RX_LLDP_AQ stays set while ice_vf_is_lldp_ena(vf) is already
false.

If the administrator then enables the FW LLDP agent or removes the VF
without another VF reset, ice_cfg_sw_rx_lldp() and ice_vsi_release() only
gate VF LLDP removal on ice_vf_is_lldp_ena(vf) (and
!ICE_FLAG_FW_LLDP_AGENT in ice_vsi_release()), so the lingering AQ rule
is skipped and remains active in firmware.  Should those removal paths
also check test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state)?

[ ... ]

> @@ -299,6 +303,9 @@ static int ice_vf_rebuild_vsi(struct ice_vf *vf)
>  	if (WARN_ON(!vsi))
>  		return -EINVAL;
> =20
> +	/* The PF reset dropped the AQ-based Rx LLDP rule */
> +	clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
> +
>  	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {

[Severity: High]
This problem wasn't introduced by this patch, but in the same file
ice_vf_update_mac_lldp_num() [1] dereferences vsi before checking
if it is NULL:

drivers/net/ethernet/intel/ice/ice_vf_lib.c:ice_vf_update_mac_lldp_num() {
	bool lldp_by_fw =3D test_bit(ICE_FLAG_FW_LLDP_AGENT, vsi->back->flags);
	bool was_ena =3D ice_vf_is_lldp_ena(vf) && !lldp_by_fw;
	bool is_ena;

	if (WARN_ON(!vsi)) {
		vf->num_mac_lldp =3D 0;
		return;
	}
}

When ice_set_vf_trust() calls ice_vf_update_mac_lldp_num(vf,
ice_get_vf_vsi(vf), false) while the VF VSI is NULL, accessing
vsi->back->flags triggers a NULL pointer dereference before WARN_ON(!vsi)
runs.

[1] https://sashiko.dev/#/bug/linux-6d6b7d33-65e2-4cb3-ad0a-bba04f6077a0

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210101501.1314=
320-1-karen.ostrowska@intel.com?part=3D1
