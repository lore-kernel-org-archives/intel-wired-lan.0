Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A7C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5EH/+deS;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNIQ5kgo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BA7640159;
	Mon, 21 Dec 2026 14:08:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JeHME7X833Ij; Mon, 21 Dec 2026 14:08:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8AD464036A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797862100;
	b=hSPvbtitXsS2YExlPK3t7OZWctNI3DenCbq0U/Z1JBuK40uPIiWkGI/5MuVT5wR4RyJl
	 0dtkzEQ2a/vAKYYz7UeENWu0nANmJ3UNA/31klmGeVQ76hRpcGBT25vUsAhPuGT6xKNRx
	 T5C/AneDstLIzZ/q2nbWML7/c0V8LtXJeTAl952kSzmXlf8eCLZhfGScRFYxmsXr28R3O
	 cj+Da9bhor6k/7V81t2WX637OqpUFegryZiNztjTKxVC6BGJbAq54NhP/9pD7sGT+hb9R
	 smUIrGXf0d0G0UKV+X8+6BmJy/C0CKYFCHhACvPFp2SrPLkRJBRSz7jXrfg/B6zOwcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797862100;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=w4qrjor61JPr1XNsGUQ//s0zMh6N4tG1fHkQEVRKmCI=;
	b=agfnA3PoytyKd0F7qoim9SWl5YjPGSfe1EQGAxQZGs9CauVspKSEYHPUQ5SY7hB0RoWk
	 GHBV+QmE1oyzyl4qTZXCvrJtOlP0j44QazIVtxYzrKT02OYpldyjfEONVfzimM4iU7v5Z
	 6+drojx8m7aGxvBjRYA59TS8x2Wa4zGuCpPGmAJmyqJgRQR54+vzU35uxjErSJfy7fOcj
	 mJxita4ysUKFct2lJ0r9E4iYwD5DnEa63a4ijHzF6o/X9i+7Hef2A4dRNCtj5f9HhWLeQ
	 1jf8DldSEorypZtNdCBQCJCK4mq8y3PUKTmTZZ1XkzMVzmutbDNXkhi1F0X9mGGH8NA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797862100;
	bh=w4qrjor61JPr1XNsGUQ//s0zMh6N4tG1fHkQEVRKmCI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=5EH/+deSclAjOaTkpwTfU8XyPGbEpr7rpPbL468ZHRXlKNpLwlQBiB5ovMECE5I4U
	 r04VB6ItLol+w/isz08n1RjyVhLH0QA8NcU7qzD2qsaVM1vBxxSTPKzm4YaYIQ0/YH
	 n/4919F1GSWyzaw4EBJzaegbr1XHY7RfKY0V0JubIERTapMAMB/mjyxeLAKKxdd761
	 Vb3acFn7fJXTRXqqDnZ+xTLqc06V2/hfpU1Cf5xlAVLV3rHgyS0vEUOXLboev5C5AI
	 oOHyHPM5x13udVLIj1ZlXtN0YPLTbNqoOHRrCTwhY7Xb7UD5zjbyHgMaZ6mq7nGiTj
	 v2gwr4D62Fgdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8AD464036A;
	Mon, 21 Dec 2026 14:08:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F784105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 75F57605E0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7jE6ZpDGp7zY for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:08:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5991F605E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=PNIQ5kgo
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5991F605E5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:08:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 767E961F16;
 Mon, 21 Dec 2026 14:08:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184A31F000D9;
 Mon, 21 Dec 2026 14:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862095;
 bh=w4qrjor61JPr1XNsGUQ//s0zMh6N4tG1fHkQEVRKmCI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PNIQ5kgo5tyS+FekvZYCottDsJmKYTMQWYNyv64SyJ6grIa5Fw5bxRBNN5QVU01uv
 RPPQj4jR4B9XgvwvY4MheHiGsejfT2W02yigi/wUXGClVafXoKPNNa/zpF4N+Q4KW/
 yPzBIQK+mZjxYzFuFBsvIRxe738mUAfSTkJR7DmUqJ38RBWcsGNu5BkNxd4WpGjfUB
 vjPAiINw9ZiEhIRyXE4bVdShmEDzRnnP4CqZwB2EYjRkqdqMnFGrZY62XXrGg8Cf1a
 vbAp0Bgjbsh0Yeb9QoQ30sbvm0cqfSz6Xar8DnjtA6WQcSjWal2O5h2YLkzeYMADQC
 T6FwVlv1elqRg==
Message-ID: <sashiko-outbox-281775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2] i40e: program MAC filters before restarting
 VSIs after a reset
To: "Tushar Vyavahare" <tushar.vyavahare@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221133753.482301-1-tushar.vyavahare@intel.com>
References: <20261221133753.482301-1-tushar.vyavahare@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:08:14 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] i40e: i40e_rebuild() syncs filters on unrebuilt VSIs with
  zero SEID
- [Medium] i40e: holding rtnl_lock() across sync AQ filters in
  i40e_rebuild()
- [Low] i40e: i40e_rebuild() syncs filters on unrebuilt VSIs with zero
  seid
--

commit 697aa0d86dbf3653ec7e712139f3ca1629176b59
Author: Tushar Vyavahare <tushar.vyavahare@intel.com>

i40e: program MAC filters before restarting VSIs after a reset

This commit moves i40e_set_promiscuous() ahead of rtnl_unlock() in
i40e_rebuild() and synchronously calls i40e_sync_vsi_filters() on all
non-SRIOV, non-releasing VSIs before unquiescing them so that MAC
filters are programmed in hardware before carrier comes back up.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/et=
hernet/intel/i40e/i40e_main.c
> index c8337bef5dbf7..0eb257c4dde0a 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
> @@ -11084,14 +11084,9 @@ static void i40e_rebuild(struct i40e_pf *pf, boo=
l reinit, bool lock_acquired)
>  	i40e_add_filter_to_drop_tx_flow_control_frames(&pf->hw,
>  						       pf->main_vsi_seid);
> =20
> -	/* restart the VSIs that were rebuilt and running before the reset */
> -	i40e_pf_unquiesce_all_vsi(pf);
> -
> -	/* Release the RTNL lock before we start resetting VFs */
> -	if (!lock_acquired)
> -		rtnl_unlock();
> -
> -	/* Restore promiscuous settings */
> +	/* Restore promiscuous settings. Do it before the filter sync below,
> +	 * which sets multicast promiscuous mode for IFF_ALLMULTI.
> +	 */
>  	ret =3D i40e_set_promiscuous(pf, pf->cur_promisc);
>  	if (ret)
>  		dev_warn(&pf->pdev->dev,
> @@ -11099,6 +11094,26 @@ static void i40e_rebuild(struct i40e_pf *pf, boo=
l reinit, bool lock_acquired)
>  			 pf->cur_promisc ? "on" : "off",
>  			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
> =20
> +	/* i40e_add_vsi() only marked the MAC filters of the rebuilt VSIs as
> +	 * new. Program them before restarting the VSIs instead of leaving it
> +	 * to the service task, as the HW drops frames for a VSI without them.
> +	 * Skip the VF VSIs, which i40e_reset_all_vfs() re-creates below.
> +	 */
> +	i40e_pf_for_each_vsi(pf, v, vsi) {
> +		if (vsi->type =3D=3D I40E_VSI_SRIOV ||
> +		    test_bit(__I40E_VSI_RELEASING, vsi->state))
> +			continue;
> +		if (i40e_sync_vsi_filters(vsi))
> +			set_bit(__I40E_MACVLAN_SYNC_PENDING, pf->state);
> +	}

[Severity: Medium]
Can this loop call i40e_sync_vsi_filters() on an unrebuilt VSI whose
vsi->seid is still 0?

i40e_prep_for_reset() clears vsi->seid to 0 on every VSI and clears
vsi->current_netdev_flags in i40e_vsi_close().  If i40e_reconstitute_veb()
fails on the main VEB, i40e_rebuild() falls back to rebuilding only the
main VSI, leaving non-main VSIs such as I40E_VSI_VMDQ2 with vsi->seid =3D=
=3D 0.

Because this loop does not gate on I40E_VSI_FLAG_FILTER_CHANGED, calling
i40e_sync_vsi_filters() sends AdminQ commands with SEID 0, re-arms
__I40E_MACVLAN_SYNC_PENDING, and can enable promiscuous mode on the PF
main VSI when IFF_PROMISC is set.  Checking !vsi->seid would avoid this.

[Severity: Low]
What happens here when an orphan VEB with an I40E_VSI_VMDQ2 VSI exists
while the main VSI has uplink_seid =3D=3D pf->mac_seid?

In that case i40e_rebuild() skips the VEB reconstitution loop altogether,
leaving the VMDQ2 VSI unrebuilt with vsi->seid =3D=3D 0 from
i40e_prep_for_reset().  Calling i40e_sync_vsi_filters() without checking
!vsi->seid then sends invalid SEID 0 AdminQ commands and logs spurious
errors for vsi 0.

> +
> +	/* restart the VSIs that were rebuilt and running before the reset */
> +	i40e_pf_unquiesce_all_vsi(pf);
> +
> +	/* Release the RTNL lock before we start resetting VFs */
> +	if (!lock_acquired)
> +		rtnl_unlock();

[Severity: Medium]
Does moving i40e_set_promiscuous() and the i40e_sync_vsi_filters() loop
ahead of rtnl_unlock() hold the global RTNL lock for too long on ports
with many VLANs or VSIs?

Previously filter syncing ran in i40e_service_task() outside rtnl_lock().
Now each VLAN broadcast filter issues a separate synchronous AdminQ
command in i40e_aqc_broadcast_filter(), where i40e_asq_send_command() can
sleep up to I40E_ASQ_CMD_TIMEOUT (250 ms) without aborting early.

With many VLANs or during multi-PF resets, this (along with any wait on
__I40E_VSI_SYNCING_FILTERS) stalls system-wide RTNL operations and
serializes PF rebuilds, working against commit 024b05f4246e ("i40e: don't
hold RTNL lock while waiting for VF reset to finish").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221133753.4823=
01-1-tushar.vyavahare@intel.com?part=3D1
