Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1CE606A337
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JcK++42d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diC7ixV3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4201C40C03;
	Thu, 17 Dec 2026 10:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ECKQ8BahbGSj; Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 46F6040C2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503047;
	b=PR6cDYNaN26ZFjD0TBZ0MlNLxGr3d6HmN+ImNJP5cwiPNhs697eBRrIEdulzYeGbu6xV
	 Gocl6P7f4bqpwN5MGPJ686sGQuZEFrbqasYAyhzwvuRQE7hzodIik8Mfm0ficvZIHx9LP
	 4Uqbk8PeF01tgB3AY/ju28Ei7N94Mo0ch51ESX/nSnDTmAGCUyz6JZ2Dv3X/pRlotQ1WU
	 06RVvCeII6AYKJTsfjiI/ZmikXJXRnEJZlth4bihWTbeDwwoOS8PalUsuMrJW9mVDgCvu
	 jYZ2+4GKtNuJ6PFIseV3ur8JE9yHhXebRovCXRC8TQKXWy/eYDIKe75JSpLUuIQdzAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KBa2gFrYHi/M7LIts8TdE55OAQfpRkQsk3OacI3tXjY=;
	b=efCRI4hmNFXi7Qaw1mJ1Ev6LHjjerF9uVZKwOu8YO7PZBTNay4alVI2DSvIReGlds7wO
	 fookR0AFPD0V2Pw/2UQNQQbThRj+dOc7CS4HAucbo6bEA7KdLa8PvD2KBXWJZmFbDGpdb
	 o/dsbYHU4JRCly/Yy7j5vCWynCNPVvRq1WbMy8QkqT86/g4bR6/ekWDC/9l3l74T1vmu+
	 93MNnpbj/PptohkX4vCAoH41dL5fELSmLsW6IJN2XNueIP+wxQe3AynsAOpxiQz0xtY6a
	 ocWIImS9+LdjsUjxq3kYI7Rk/XwgjHDzC1G8zQjNpZjkloOo8VWfgVISUs5Lx1vDgQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503047;
	bh=KBa2gFrYHi/M7LIts8TdE55OAQfpRkQsk3OacI3tXjY=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=JcK++42d3ZRrRRj7oLTCD18YgYgz6tIiUy+omEd8nS4eRa3xGOzaVPLu3XVUGh+Ns
	 IcHKDBQaa+xg6ww0LDlf1yKt6gnV7U3SGj8Dl1rn1lOLkL9AI5t8oaMNiF8Oje7iYP
	 Yqq94aqTKmoC4iJXf+4Qzhr8F/6f8VlpE8a3aW84EUeVNvht7QwO3stRFr7KjYhFYL
	 XiMkip31zUHM++EaQjnRGF3QZbB+91CYQTzjnjCdtNIACf/PVD91mTiJBGjrv6CCEq
	 LfTRTRT2ER0mmTY3AZzha2O066Hw7sDkctZRzueAmRNNujoGc0+CjuOlfkzm2i5cjF
	 Z/+r4dvVpiK4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46F6040C2E;
	Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A5B89105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B98260ED7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V8xT7Ei2dPsP for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B86E960B36
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=diC7ixV3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B86E960B36
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 834EB45075;
 Thu, 17 Dec 2026 10:24:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A491F00936;
 Thu, 17 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503040;
 bh=KBa2gFrYHi/M7LIts8TdE55OAQfpRkQsk3OacI3tXjY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=diC7ixV3mnMK7W/XO/UHlVViXzVgHQS/WcX93O7SXT3vTQrb0/tvo62veY/7GqEGf
 gjdPtD5TsHHFf5OhLvXja5wqNjXL7AxJCD27KGuzdxMRPQyCUNNDGrbf5VVEkFnxDY
 chM4DLH9fYT0pjchTLTR5ibGxv/RZXncXhYlcsGviRTPJrXpc/rjFV4oW9wgngB+0d
 g7l4aVlt/Q5Gu0y6eDQVdAIJgvhEc7Bp2zHsV+fwdl1ArfR0QNCbtkrYE6L/UFmkof
 /hs9yleqSqspqIXqWkkPJCa34AOgkhAzkbuWQNyYlO/r0MkdAEI6XpzMTlWWgpedv3
 RIBNmub8wWWCQ==
Message-ID: <sashiko-outbox-275030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 12/14] idpf: psp: add psp work and tx key
 insertion completion
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-13-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-13-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:59 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: spin_lock_bh() in PSP response helpers under plain
  xn->xn_lock
--

commit 23a74826d4df6718fc9d51bf465b12a7c4c3bd56
Author: Stan Iliev <stani@google.com>

idpf: psp: add psp work and tx key insertion completion

This commit adds the PSP workqueue and delayed work to send queued TX key
deletion requests, introduces VIRTCHNL2_OP_PSP_INSERT_KEYS along with the
insertion completion helpers and timeout timer, and quiesces pending PSP
work on reset and remove.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index ba7e1dc567c6d..26527b27678ce 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c

[ ... ]

> @@ -192,22 +370,74 @@ void idpf_psp_tx_key_put(struct idpf_psp_tx_key *ke=
y)
>   * The deletion requests are sent by the PSP work, which releases the
>   * reference taken on @key once the SA index was deleted, see
>   * idpf_send_delete_psp_keys(). No deletion is queued during a reset or
> - * remove: the SADB is flushed by the reset, and by the function reset on
> - * remove.
> + * remove, nor once idpf_psp_quiesce() dropped the queued ones: the SADB=
 is
> + * flushed by the reset, and by the function reset on remove.
>   */
>  void idpf_psp_queue_delete(struct idpf_adapter *adapter,
>  			   struct idpf_psp_tx_key *key)
>  {
>  	struct idpf_adapter_psp *psp =3D &adapter->psp;
> +	bool queued;
> =20
>  	if (idpf_is_reset_in_prog(adapter) ||
>  	    test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
>  		return;
> =20
> -	idpf_psp_tx_key_get(key);
>  	spin_lock_bh(&psp->del_lock);
> -	list_add_tail(&key->del_node, &psp->del_list);
> +	queued =3D !psp->del_stopped;
> +	if (queued) {
> +		idpf_psp_tx_key_get(key);
> +		list_add_tail(&key->del_node, &psp->del_list);
> +	}
>  	spin_unlock_bh(&psp->del_lock);
> +
> +	if (queued)
> +		idpf_queue_psp_work(adapter);
> +}
> +
> +/**
> + * idpf_psp_tx_key_inserted - Complete the insertion of a TX key
> + * @adapter: private data struct
> + * @key: TX key of an insert request
> + * @saidx: SA index the key was inserted at, see idpf_psp_saidx_ok()
> + *
> + * Called from the insert response callback, must not sleep.
> + */
> +void idpf_psp_tx_key_inserted(struct idpf_adapter *adapter,
> +			      struct idpf_psp_tx_key *key, u32 saidx)
> +{
> +	bool deleted;
> +
> +	atomic_inc(&adapter->psp.keys_inserted);
> +
> +	spin_lock_bh(&key->lock);
> +	key->hw_idx =3D saidx;
> +	deleted =3D key->idx =3D=3D IDPF_PSP_IDX_DELETED;
> +	if (!deleted)
> +		WRITE_ONCE(key->idx, saidx);
> +	spin_unlock_bh(&key->lock);
> +
> +	/* The key was deleted while its insertion was pending */
> +	if (deleted)
> +		idpf_psp_queue_delete(adapter, key);
> +}
> +
> +/**
> + * idpf_psp_tx_key_failed - Fail the insertion of a TX key
> + * @adapter: private data struct
> + * @key: TX key of an insert request
> + *
> + * Called from the insert response callback, must not sleep.
> + */
> +void idpf_psp_tx_key_failed(struct idpf_adapter *adapter,
> +			    struct idpf_psp_tx_key *key)
> +{
> +	atomic_inc(&adapter->psp.insert_errors);
> +
> +	spin_lock_bh(&key->lock);
> +	if (key->idx =3D=3D IDPF_PSP_IDX_IN_PROG)
> +		WRITE_ONCE(key->idx, IDPF_PSP_IDX_ERROR);
> +	spin_unlock_bh(&key->lock);
>  }

[Severity: Medium]
Is it safe for idpf_psp_tx_key_inserted(), idpf_psp_tx_key_failed(), and
idpf_psp_queue_delete() to use spin_lock_bh()/spin_unlock_bh() when invoked
from the libie async response callback?

libie_ctlq_xn_process_recv() and libie_xn_check_async_timeout() run from
idpf_mbx_task() in process context with BH enabled and invoke xn->resp_cb()
while holding plain spin_lock(&xn->xn_lock):

drivers/net/ethernet/intel/libie/controlq.c:libie_ctlq_xn_process_recv() {
	...
	spin_lock(&xn->xn_lock);
	...
	if (xn->state =3D=3D LIBIE_CTLQ_XN_ASYNC) {
		xn->resp_cb(xn->send_ctx, response, status);
	...
}

On non-RT kernels, spin_unlock_bh() inside resp_cb drops the softirq disable
count back to zero while xn->xn_lock is still held, running do_softirq()
under the spinlock and triggering lockdep warnings once idpf_set_rx_mode()
acquires xn->xn_lock with BH disabled.

On CONFIG_PREEMPT_RT, spin_lock_bh() under plain spin_lock(&xn->xn_lock)
acquires the BH local lock inside xn->xn_lock, inverting the lock order
established by idpf_set_rx_mode() -> idpf_send_mb_msg() ->
libie_ctlq_xn_send().

Should libie hold xn->xn_lock with spin_lock_bh(), or release xn->xn_lock
before invoking resp_cb()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D12
