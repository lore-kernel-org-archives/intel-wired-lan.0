Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A125606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 14:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tlrO9fC9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Afjt43SY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E096F40576;
	Fri,  1 Jan 2027 14:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1YloOOVS16a9; Fri,  1 Jan 2027 14:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D41D1406DA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812838;
	b=aqt0lbDD30cb+3+kshsS8onyvdlW82rp3vRs8aNd/7sZUJMFe/e/zVx2ayomJQ3Tx5Y2
	 h0TJrZOqTcjCc7jajYcQOHL4igcjI+70qoscB4IUpTxTjJlwxBtxV6FimEvQCnvSGjCyn
	 WQ2mlh9FJJulbV5+9WxCZdHdfykOYEqo+MZkydn66pZeplLyG+cjJpzoyiwYjrmvXHzng
	 PtQW6Zr7rEyLjS27Angp4fB9uOY+TLEWrh1Mp7BM9aDn0C8dXjdVpmdF+67aIPvmRZjRN
	 LQmwifLdDMvDSueyI6zE4Fw5/eNsp1cI0GYI4y/riOwgTEq79XXYC2z5sEANHgGU9GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=X1HDYkHwTLTDEnuk1udVcllp6u+k9KIvatX+guoSz58=;
	b=cc4VE5njZJpPrMjvbmVljb5lu1o7Jb5wjU9drDHpFEds9qeeNwM2s0djoEgZ9Q2t7R8u
	 iVAOr6jQQ8sjOHv46VV1OfbMyM19niCAWuNQFuRZAuuBPcFuskXMhmRxrNYug/jVuW9pN
	 d0H4GZi2HOtcXwJ/KxGqNB5Sdn0Ck72M55qAoRDT+fSQf8VsQ3yABymS4+oeALrx0BOgg
	 m04UU6blwsnKUUdkKR4ZEKpPGrtU2Ora6UNIiyphv2X/QkXxE+5BE8nYuIxbulBNQUzMw
	 NGWUexyT7L1lBJQkecMerGeGrW5YYcG3adCpeWIjuMk+XR3dJHs/6MGMKlHDm6nh5hQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798812838;
	bh=X1HDYkHwTLTDEnuk1udVcllp6u+k9KIvatX+guoSz58=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=tlrO9fC9FxEgyulNfP20uHW7t+g5/5w2au8eT9YssTLHanS1ECDatCvOHYjNI427N
	 RRzHvGTMpGM/I2WcC2xElV4eLTpZhu700y+MSuic+1ho5jTLQpO06AT3O7pH/TO2gl
	 3OpZWgKCwqKiuCd02gibtTBDuVS4f4hPGeNStFnmvbkTuVmmqhl59Frd4lU6Dvh7oS
	 Q7dTb+VvnfFUdk5Vvqft7sry0dKxdvQ+Lh/jvoAw6HZ94RfZdZNUk6IEqx47TLJXGQ
	 tnS5HS8vNOUNGDcXrNZ+4Md1/+r6koBZNauDP2xF2+24IVVXwYLjJ7cDPtVY/Gt+GB
	 7OUX2Ny1xQ7Bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D41D1406DA;
	Fri,  1 Jan 2027 14:13:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D5F6D7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0DF4780BFE
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O24IOcA3GevI for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 14:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BF6F380BEC
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Afjt43SY
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF6F380BEC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 90D00609E7;
 Fri,  1 Jan 2027 14:13:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DE01F000C4;
 Fri,  1 Jan 2027 14:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798812832;
 bh=X1HDYkHwTLTDEnuk1udVcllp6u+k9KIvatX+guoSz58=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Afjt43SY7k/tlIZeBuW4fVY3Qxa0ifi2k0eNJ/ZWYid7yXLqLVXhnlbt6AVvJwCfU
 XJFnVynT2s32jxKcV1d/KfCBgWa7o5SBqKmoAMIWIawJDdfo6rx8iY2HvU8kd06QxC
 iILf6Xdu3SiMPFv3a6wI5JxmUcr8ds2nv5zD5uTlcTvzd3Rp15/8595RQ/T0Akn9/7
 ydmrlIO0ZXqmKbReq1QDMPfXqTnioXwuCpOzr3wNnkMZEy+D1YA9ddpTZhmmrvxGTt
 QLIvNAruzFXnqoWi/y8Ez7ei0AbJkXn2moxDz4x2zmvnKVjbzVQNqSqIt654sd77yl
 9lvxZjU4JWpCQ==
Message-ID: <sashiko-outbox-294759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 2/3] i40e: only enable and disable queues
 owned by the VF
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261231141228.366722-4-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
 <20261231141228.366722-4-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 14:13:51 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] i40e: ADq bitmap check trusts ch[].num_qps over
  vsi->alloc_queue_pairs
- [High] i40e: unsynchronized VSI access in i40e_ctrl_vf_rings() races
  with reset
- [Medium] i40e: queue disable still aborts on first error inside a VSI
- [Medium] i40e: unguarded VSI dereference in
  i40e_vc_validate_vqs_bitmaps()
- [Low] i40e: unlocked multi-read of vf->adq_enabled across queue
  control
--

commit 25df9aa62e943a4dffa07162a40447cb290aacbc
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

i40e: only enable and disable queues owned by the VF

This commit validates VIRTCHNL_OP_ENABLE_QUEUES and
VIRTCHNL_OP_DISABLE_QUEUES queue bitmaps against the VF's allocated
queues and splits them across traffic-class VSIs when ADq is enabled.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers=
/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> index 575da205f06fa..0f3d7b687de04 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> @@ -2585,17 +2585,81 @@ static int i40e_ctrl_vf_rx_rings(struct i40e_vsi =
*vsi, unsigned long q_map,

[ ... ]

> +static int i40e_ctrl_vf_rings(struct i40e_vf *vf,
> +			      struct virtchnl_queue_select *vqs, bool enable)
> +{
> +	unsigned long rx_map =3D vqs->rx_queues, tx_map =3D vqs->tx_queues;
> +	int num_vsi =3D vf->adq_enabled ? vf->num_tc : 1;

[Severity: Low]
Can vf->adq_enabled change between these unlocked reads?

For a single request, vf->adq_enabled is read without synchronization in
i40e_vc_validate_vqs_bitmaps(), here for num_vsi, and again inside the
loop for num_q.  A concurrent host VF reset (for example via
i40e_ndo_set_vf_mac()) calls i40e_alloc_vf_res(), which clears
vf->adq_enabled if pf->queues_left is too low:

CPU0                                  CPU1
i40e_service_task()                   i40e_ndo_set_vf_mac()
  ...                                   ...
  i40e_vc_validate_vqs_bitmaps()
    reads vf->adq_enabled (true)
                                        i40e_alloc_vf_res()
                                          vf->adq_enabled =3D false;
  i40e_ctrl_vf_rings()
    num_vsi =3D 1;  <-- upper TC bits silently dropped

In this interleaving, upper ADq bitmap bits are silently skipped while
returning 0 to the VF.  If vf->adq_enabled is cleared between computing
num_vsi and num_q, VSI 0 is masked with vsi->alloc_queue_pairs instead of
vf->ch[0].num_qps, applying TC 1 bitmap bits to VSI 0 before failing with
-ENODEV.

[ ... ]

> +	for (i =3D 0; i < num_vsi; i++) {
> +		u16 idx =3D i ? vf->ch[i].vsi_idx : vf->lan_vsi_idx;
> +		struct i40e_vsi *vsi =3D pf->vsi[idx];
> +		unsigned long mask;
> +		u16 num_q;
> +
> +		/* index zero is the main VSI of the PF */
> +		if (!idx || !vsi)
> +			return -ENODEV;

[Severity: High]
Can a concurrent VF reset or SR-IOV teardown free vsi while
i40e_ctrl_vf_rings() is sleeping on its queues?

i40e_ctrl_vf_rings() runs from i40e_service_task() without holding
pf->switch_mutex, rtnl_lock, or a VSI reference, and passes vsi into
i40e_ctrl_vf_rx_rings() and i40e_ctrl_vf_tx_rings(), which sleep in
usleep_range() while dereferencing vsi->seid, vsi->base_queue, and
vsi->back.  During SR-IOV teardown, pci_disable_sriov() triggers
VIRTCHNL_OP_DISABLE_QUEUES right before i40e_free_vf_res() frees both
LAN and ADq VSIs without clearing I40E_VF_STATE_ACTIVE:

CPU0                                CPU1
i40e_service_task()                 i40e_free_vfs()
  ...                                 pci_disable_sriov()
  i40e_ctrl_vf_rings()                i40e_free_vf_res()
    vsi =3D pf->vsi[idx]                  i40e_vsi_release(vsi)
    i40e_ctrl_vf_tx_rings(vsi, ...)       i40e_vsi_clear(vsi)
      i40e_control_wait_tx_q(...)           i40e_put_lump(...)
        usleep_range(...)                   kfree(vsi)
      vsi->base_queue + q_id  <-- use-after-free

This causes a use-after-free on struct i40e_vsi and can enable or disable
hardware queues already returned to pf->qp_pile.  While the LAN VSI
already lacked synchronization, this patch extends the unsynchronized
sleeping VSI access to ADq channel VSIs during
VIRTCHNL_OP_DISABLE_QUEUES.

> +
> +		num_q =3D vf->adq_enabled ? vf->ch[i].num_qps :
> +					  vsi->alloc_queue_pairs;
> +		mask =3D BIT(num_q) - 1;

[Severity: High]
Can vf->ch[i].num_qps exceed vsi->alloc_queue_pairs?

With ADq enabled, both i40e_vc_validate_vqs_bitmaps() and
i40e_ctrl_vf_rings() trust vf->ch[i].num_qps without bounding it by each
VSI's vsi->alloc_queue_pairs.  A VF can send VIRTCHNL_OP_REQUEST_QUEUES
for 1..3 queues (which persists in vf->num_req_queues) before or after
enabling ADq with 4 queues per TC; on reset, i40e_alloc_vf_res() sets
pf->num_vf_qps =3D vf->num_req_queues, so i40e_vsi_setup() only allocates
vsi->alloc_queue_pairs queues from pf->qp_pile while vf->ch[i].num_qps
remains 4.

When the VF then sends VIRTCHNL_OP_ENABLE_QUEUES or
VIRTCHNL_OP_DISABLE_QUEUES, i40e_ctrl_vf_rings() passes queue offsets >=3D
vsi->alloc_queue_pairs to i40e_ctrl_vf_rx_rings() and
i40e_ctrl_vf_tx_rings(), allowing the VF to start or stop hardware queues
belonging to neighboring VSIs.  Validating each TC slice against
vsi->alloc_queue_pairs (or keeping vf->ch[i].num_qps <=3D
vsi->alloc_queue_pairs) would close this gap.

[ ... ]

> +		} else {
> +			/* the VF frees its rings, so try to stop them all */
> +			if (i40e_ctrl_vf_tx_rings(vsi, tx_map & mask, false))
> +				ret =3D -EIO;
> +			if (i40e_ctrl_vf_rx_rings(vsi, rx_map & mask, false))
> +				ret =3D -EIO;
> +		}

[Severity: Medium]
Do i40e_ctrl_vf_tx_rings() and i40e_ctrl_vf_rx_rings() still stop on the
first failing queue?

Both helpers break out of their for_each_set_bit() loops on the first
non-zero return from i40e_control_wait_tx_q() or
i40e_control_wait_rx_q().  If disabling one queue times out in a VSI, all
higher-numbered queues in that VSI are left enabled in hardware when the
VF unconditionally frees its Tx and Rx rings in
iavf_virtchnl_completion().

When enable is false, recording the error and continuing through the
remaining set bits in i40e_ctrl_vf_tx_rings() and i40e_ctrl_vf_rx_rings()
would match the intent here and in the commit message.

[ ... ]

> -static bool i40e_vc_validate_vqs_bitmaps(struct virtchnl_queue_select *v=
qs)
> +static bool i40e_vc_validate_vqs_bitmaps(struct i40e_vf *vf,
> +					 struct virtchnl_queue_select *vqs)
>  {
> +	u16 num_q =3D 0;
> +	int i;
> +
> +	if (vf->adq_enabled) {
> +		for (i =3D 0; i < vf->num_tc; i++)
> +			num_q +=3D vf->ch[i].num_qps;
> +	} else {
> +		num_q =3D vf->pf->vsi[vf->lan_vsi_idx]->alloc_queue_pairs;
> +	}
> +
>  	if ((!vqs->rx_queues && !vqs->tx_queues) ||
> -	    vqs->rx_queues >=3D BIT(I40E_MAX_VF_QUEUES) ||
> -	    vqs->tx_queues >=3D BIT(I40E_MAX_VF_QUEUES))
> +	    vqs->rx_queues >=3D BIT(num_q) ||
> +	    vqs->tx_queues >=3D BIT(num_q))
>  		return false;

[Severity: Medium]
Can pf->vsi[vf->lan_vsi_idx] be NULL, freed, or index 0 here?

Unlike i40e_ctrl_vf_rings(), which runs later and checks (!idx || !vsi),
this dereferences pf->vsi[vf->lan_vsi_idx] without guarding against a
concurrent VF reset or SR-IOV teardown:

CPU0                                CPU1
i40e_service_task()                 i40e_free_vfs()
  ...                                 i40e_free_vf_res()
  i40e_vc_validate_vqs_bitmaps()        i40e_vsi_release(vsi)
                                          pf->vsi[idx] =3D NULL
                                          kfree(vsi)
    pf->vsi[vf->lan_vsi_idx]->...  <-- NULL deref / use-after-free

Depending on the interleaving, this can hit a NULL pointer dereference, a
use-after-free, or read pf->vsi[0] (the PF main LAN VSI, whose
alloc_queue_pairs can be >=3D BITS_PER_LONG and cause shift undefined
behavior in BIT(num_q)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231141228.3667=
22-2-omermetekaya0@gmail.com?part=3D2
